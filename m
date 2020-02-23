From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Make build options configurable
Date: Sun, 23 Feb 2020 17:08:58 +0000
Message-ID: <53222.rc383021694@nixpkgs.nixlore.dev>
In-Reply-To: <53222.patch.fcd9083a4abc@nixpkgs.nixlore.dev>
References: <53222@nixpkgs.nixlore.dev> <53222.patch.fcd9083a4abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222#discussion_r383021694
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,22 +1,192 @@
> [...]
> +      # "time-epoch" = 1;
> +
> +      # NixOS doesn't need SysV init compatibility.
> +      "sysvinit-path" = "";
> +      "sysvrcnd-path" = "";
> +
> +      # Needed if the gnu-efi feature is enabled; ignored otherwise.
> +      "efi-includedir" = "${toString gnu-efi}/include/efi";

Why do you need `toString`?
