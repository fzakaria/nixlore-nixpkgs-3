From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 08:25:15 +0000
Message-ID: <578640.rc4910057179@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4910057179
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214082515.ncZaqJ8GpbF-xC3Rz-OgaP_LtcqOuheBfa6ytIhta80@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +          mkdir -p vendor
> +
> +          runHook postBuild
> +        ''
> +      );
> +
> +      installPhase = ''

```suggestion
      installPhase = (args.installPhase or ''
```
`extendMkDerivation` has arguably a bit of a footgun in that values passed to the builder don't automatically override the values set in this attrset, so right now it's impossible to override those phases. Note how `module.nix` also does this as a workaround.
