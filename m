From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Fri, 20 Nov 2026 19:14:42 +0000
Message-ID: <589125.rc4646638393@nixpkgs.nixlore.dev>
In-Reply-To: <589125.rc4645504886@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.rc4645504886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4646638393
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120191442.zFH90d9FHFAD-_NFlJccevB_mNOplE7ysaWYMTSr_HA@z>

> diff --git a/pkgs/by-name/t3/t3code/capture-helper.nix b/pkgs/by-name/t3/t3code/capture-helper.nix
> @@ -0,0 +1,47 @@
> [...]
> +  wayland,
> +  dbus,
> +  backend,
> +  src,
> +  version,
> +}:
> +
> +rustPlatform.buildRustPackage {

yes, only KDE and Hyprland Wayland use the Rust helpers, but the same Linux build can run in either session, so T3 Code ships both and picks the one it needs at runtime. Both were already missing in 0.1.8, so this fix fits in the same PR.
