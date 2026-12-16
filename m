From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:24:34 +0000
Message-ID: <533343.rc4945024027@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4945024027
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
> @@ -1,126 +1,583 @@
> [...]
> +            etc_fd.as_fd(),
> +            "",
> +            MoveMountFlags::MOVE_MOUNT_F_EMPTY_PATH
> +                | MoveMountFlags::MOVE_MOUNT_T_EMPTY_PATH
> +                | MoveMountFlags::MOVE_MOUNT_BENEATH,
> +        )
> +        .with_context(|| format!("Failed to move new overlay beneath {}", layout.etc))?;
> +

At this point, if anything fails, the system is left in an unrecoverable state and the next run of this function will delete the currently live upperdir.

Not sure what is the easiest way to proceed but it is not atomic enough. There's a bunch of EXDEV sites that are hiding here that didn't exist before.

Perhaps try renameat2 before to test for EXDEV?
