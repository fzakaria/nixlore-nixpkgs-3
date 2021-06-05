From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sat, 05 Jun 2021 19:48:00 +0000
Message-ID: <88093.rc646028856@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc646007924@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc646007924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r646028856
X-GitHub-Login: SuperSandro2000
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

I have a swap drive to not murder my main drive and keep it longer. I don't think it is that hard tbh. I just told swap to use /dev/sdX and then it was done.
