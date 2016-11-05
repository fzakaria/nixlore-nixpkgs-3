From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Sat, 05 Nov 2016 16:01:42 +0000
Message-ID: <20108.rc86667999@nixpkgs.nixlore.dev>
In-Reply-To: <20108.patch.6bfe04277f40@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev> <20108.patch.6bfe04277f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#discussion_r86667999
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    # It's OK to change the built-time dependencies
> +    allowCustomOverrides = true;
> +    bootStdenv = stdenvCross;
> +    inherit system platform crossSystem config;
> +  };
> +
> +  stdenvCross = with buildPackages;
> +    makeStdenvCross vanillaStdenv crossSystem binutilsCross gccCrossStageFinal;

Do not use with, to prevent issues caused by adding names such as `vanillaStdenv` & `crossSystem` at the top-level of nixpkgs set, or from the config override.
