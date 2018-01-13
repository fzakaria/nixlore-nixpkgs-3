From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Sat, 13 Jan 2018 01:32:07 +0000
Message-ID: <33813.rc161358910@nixpkgs.nixlore.dev>
In-Reply-To: <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev> <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#discussion_r161358910
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -233,13 +225,13 @@ let
>            maintainers.thoughtpolice
>          ];
>          platforms = platforms.linux;
> -      } // extraMeta;
> -    };
> +      };
> +    } // extraMeta;

This doesn't make sense to me. Why shouldn't `extraMeta` be merged with the existing `meta` attribute?
