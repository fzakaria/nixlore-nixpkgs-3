From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] mkMautrixBridge: init
Date: Thu, 17 Dec 2026 21:41:19 +0000
Message-ID: <600133.rc4969595226@nixpkgs.nixlore.dev>
In-Reply-To: <600133.patch.44b347e0ec26@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev> <600133.patch.44b347e0ec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133#discussion_r4969595226
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217214119.B_Yv5X0BXUDXq0cAMs8oJbfeQCB09KD7za6w_2oD8ZM@z>

> diff --git a/pkgs/build-support/mautrix-bridge/default.nix b/pkgs/build-support/mautrix-bridge/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +        args.src or (fetchFromGitHub {
> +          owner = "mautrix";
> +          inherit repo hash;
> +          inherit (finalAttrs) tag;
> +        });
> +
> +      buildInputs = lib.optional (!withGoolm) olm ++ args.buildInputs or [ ];
> +      tags = lib.optional withGoolm "goolm" ++ args.tags or [ ];

```suggestion
      tags = lib.optional (!withGoolm) "libolm" ++ args.tags or [ ];
```
