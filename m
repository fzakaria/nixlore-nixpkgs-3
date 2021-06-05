From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sat, 05 Jun 2021 18:52:28 +0000
Message-ID: <88093.rc646023733@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc646007924@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc646007924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r646023733
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,87 @@
> [...]
> +          Whether to create swapfiles dynamically using the SwapSpace manager.
> +          Files will be added and removed based on current memory usage.
> +        '';
> +      };
> +
> +      path = mkOption {
> +        type = types.path;
> +        default = "/var/lib/swap";

@SuperSandro2000 could you elaborate? Do you mean people choosing devices instead of paths? That seems really hard to implement vs having them choose a path?
