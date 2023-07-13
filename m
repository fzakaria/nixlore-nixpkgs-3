From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 13 Jul 2023 17:26:51 +0000
Message-ID: <56227.rc1262863932@nixpkgs.nixlore.dev>
In-Reply-To: <56227.rc1262862419@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.rc1262862419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r1262863932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -36,16 +55,326 @@ let
> [...]
> +      '';
> +    };
> +
> +    allowBroken = mkMeta {
> +      default = builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
> +      defaultText = ''builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1"'';
> +      feature = "permit evaluation of broken packages";
> +    };

(except for the new ones that don't exist yet)
