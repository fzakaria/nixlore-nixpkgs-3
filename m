From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: fix bash completion
Date: Fri, 01 Jan 2027 16:17:03 +0000
Message-ID: <610108.rc5117564827@nixpkgs.nixlore.dev>
In-Reply-To: <610108.patch.78a197baac73@nixpkgs.nixlore.dev>
References: <610108@nixpkgs.nixlore.dev> <610108.patch.78a197baac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610108#discussion_r5117564827
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101161703.GX8pZXyG5q6BJ0FJAIPLGDWtGZ5c4KC0HeS5ui5zMZs@z>

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -47,6 +49,9 @@ php.buildComposerProject2 (finalAttrs: {
>            xz
>          ]
>        }
> +
> +    installShellCompletion --cmd composer \

shouldn't this be
```nix
  postInstall = ''
    wrapProgram $out/bin/composer \
      --prefix PATH : ${lib.makeBinPath [ ... ]}
  ''
  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd composer \
      --bash <(php $out/share/php/composer/bin/composer completion bash)
  '';
```
I skipped the content of the wrapper.
