From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:30:38 +0000
Message-ID: <533343.rc4945097600@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4945097600
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
> @@ -1,126 +1,583 @@
> [...]
> -    match xattr::remove(path, OVERLAY_OPAQUE_XATTR) {
> -        Ok(()) => {
> -            log::info!("Cleared stale opaque marker from {}.", path.display());
> -        }
> +/// Strip `trusted.overlay.*` xattrs from an upperdir directory.
> +///
> +/// opaque, redirect and origin all reference the old lowerdir.
> +fn clear_overlay_xattrs(path: &Path) {

It seems to me this is only called for new metadata layers, old files not managed by environment.etc anymore do not receive this treatment and continue to possess their overlay xattrs. I'm not so sure this is a good idea, perhaps all dirs should receive a xattrs cleanup?
