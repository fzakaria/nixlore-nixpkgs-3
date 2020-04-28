From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Make build options configurable
Date: Tue, 28 Apr 2020 21:35:07 +0000
Message-ID: <53222.rc416937946@nixpkgs.nixlore.dev>
In-Reply-To: <53222.rc383021694@nixpkgs.nixlore.dev>
References: <53222@nixpkgs.nixlore.dev> <53222.rc383021694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222#discussion_r416937946
X-GitHub-Login: jameysharp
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

I think you're right that this doesn't need `toString`, but I copied those settings directly from the existing code and I didn't want to change anything like that. Those `toString` calls are still in the current version of the package, even.
