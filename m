From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Wed, 16 Dec 2026 11:19:54 +0000
Message-ID: <533343.rc4944965542@nixpkgs.nixlore.dev>
In-Reply-To: <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev> <533343.patch.d044c4931387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343#discussion_r4944965542
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs b/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs
> @@ -1,126 +1,583 @@
> [...]
> +///
> +/// Overlayfs assumes the lowerdir never changes for a given upperdir, but
> +/// we swap it on every switch. See <https://github.com/NixOS/nixpkgs/issues/505475>.
> +fn reconcile_upperdir(metadata_root: &Path, upperdir: &Path) -> Result<()> {
> +    reconcile_dir(metadata_root, upperdir)
> +}
> +
> +fn reconcile_dir(metadata_dir: &Path, upper_dir: &Path) -> Result<()> {

I think this is a new behavior that contradict the manual, e.g. "files that have been modified will NOT be overwritten".
