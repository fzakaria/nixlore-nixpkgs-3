From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 04 Oct 2019 22:46:04 +0000
Message-ID: <70389.rc331710055@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331710055
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ]
> +    ++ lib.optionals (pythonSupport) [ "--with-python" ]
> +    ++ lib.optionals (gaiaSupport) [ "--with-gaia" ]
> +    ++ lib.optionals (withVamp) [ "--with-vamp" ]
> +    ++ lib.optionals (withExamples) [ "--with-examples" ]
> +  ;
> +
> +  meta = with lib; {

Note that it might also be a good idea to add a [`platforms` attribute](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) here, because the change in https://github.com/NixOS/nixpkgs/pull/70392 doesn't enable the `absubmit` plugin by default and thus once someone is enabling the plugin, they won't get binaries for `essentia` from the cache.
