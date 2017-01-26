From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 16:58:26 +0000
Message-ID: <16654.rc98039376@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.264db4e30936@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.264db4e30936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98039376
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -472,19 +472,37 @@ in
> [...]
> +        { program = "mount.ecryptfs_private";
> +          source  = "${pkgs.ecryptfs.out}/bin/mount.ecryptfs_private";
> +          owner   = "root";
> +          group   = "root";
> +          setuid  = true;
> +        }
> +      );
> +

This replaces two lines of code with 25 lines of code to apparently accomplish the same thing. That doesn't seem like an improvement...
