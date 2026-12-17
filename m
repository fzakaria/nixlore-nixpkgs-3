From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkMautrixBridge: init
Date: Thu, 17 Dec 2026 21:41:19 +0000
Message-ID: <600133.rc4969595226@nixpkgs.nixlore.dev>
In-Reply-To: <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev> <600133.patch.cfd1c73b086c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133#discussion_r4969595226
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217214119.nbaSj137bqpxK8zLY7YLbskE97qH-7A45oSySlw5_54@z>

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
