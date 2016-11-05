From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Sat, 05 Nov 2016 17:48:36 +0000
Message-ID: <20108.rc86670129@nixpkgs.nixlore.dev>
In-Reply-To: <20108.rc86667999@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev> <20108.rc86667999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#discussion_r86670129
X-GitHub-Login: Ericson2314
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

Good point
