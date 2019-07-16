From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Tue, 16 Jul 2019 16:49:01 +0000
Message-ID: <64306.rc304014042@nixpkgs.nixlore.dev>
In-Reply-To: <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r304014042
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -299,7 +496,116 @@ in
> [...]
> +          Email will only be sent if value is defined.
> +        '';
> +      };
> +
> +      email.program = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "mail";

It might make sense to use `pkgs.system-sendmail` by default here.

Also need to make sure ZED can get access to these executables through `PATH` (if using a non-path executable). Should maybe be noted in the description or supported somehow.
