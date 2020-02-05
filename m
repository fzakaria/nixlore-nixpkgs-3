From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Iodine: ipv6 support, updates, hardening, nixos test....
Date: Wed, 05 Feb 2020 19:49:11 +0000
Message-ID: <79120.rc375472181@nixpkgs.nixlore.dev>
In-Reply-To: <79120.rc375159349@nixpkgs.nixlore.dev>
References: <79120@nixpkgs.nixlore.dev> <79120.rc375159349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79120#discussion_r375472181
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -35,45 +37,48 @@ in
> [...]
> +                relay = mkOption {
> +                  type = types.str;
> +                  default = "";
> +                  description = "DNS server to use as a intermediate relay to the iodined server";
> +                  example = "8.8.8.8";
> +                };
> +
> +                extraConfig = mkOption {

I'd like not to do this renaming:
1. it's a breaking change for an arguably low improvement
2. iodine only means of configuration are arguments file so it's not ambiguous
3. This appears in the diff because I reformatted the file with nixpkgs-fmt, but this is outside the scope of this PR. I welcome "en passant" improvements, but let's restrain ourselves to trivial changes.
