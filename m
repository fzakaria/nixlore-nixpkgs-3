From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Wed, 16 Dec 2026 16:13:53 +0000
Message-ID: <432526.rc4949144381@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4949144381
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216161353.XLDJzN48FjTUStoERD2BYi8RtfyLCmjG8TUEy6PrDoA@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +          finalAttrs.finalPackage
> +        ];
> +        script = ''
> +          gz sdf --version
> +          gz help | grep -F "sdf"
> +          touch $out
> +        '';
> +      };

Consider adding a little helper command to `gz-tools.passthru`, such that this could be


```suggestion
      gz-plugin = gz-tools.passthru.testPlugin finalAttrs.finalPackage "sdf";
```

if you anticipate adding more gz-tools plugins and this being a pattern that gets used.
