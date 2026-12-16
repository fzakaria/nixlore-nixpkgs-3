From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:21:00 +0000
Message-ID: <533343.rc4944978426@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4944978426
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
> @@ -1,126 +1,583 @@
> [...]
> +                .with_context(|| format!("Failed to mount erofs {image} via {loopdev}"))
> +        }
> +        Err(e) => Err(e).with_context(|| format!("Failed to mount erofs {image}")),
>      }
> +}
> +
> +fn build_erofs(source: &str, attrs: MountAttrFlags) -> rustix::io::Result<OwnedFd> {
> +    let fs = fsopen("erofs", FsOpenFlags::FSOPEN_CLOEXEC)?;

I believe the kernel requirement ≥ 6.6 only applies to switchable systems, you are making it required for non-switchable systems, the assertion should be updated.
