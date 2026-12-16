From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:27:31 +0000
Message-ID: <533343.rc4945060757@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4945060757
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
> @@ -1,126 +1,583 @@
> [...]
> +
> +    let meta = build_metadata(&layout.metadata_image)?;
> +    let meta_path = PathBuf::from(format!("/proc/self/fd/{}", meta.as_raw_fd()));
> +
> +    let mount_rw = match &layout.rw {
> +        // The live overlay still has the upperdir open.
> +        Some(rw) if live => {
> +            let next = snapshot_upperdir(rw)?;

If `.rw-etc` is a separate bind mount (wink wink impermanence lovers), link_tree will fail with EXDEV at hardlink time.
