From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 16:44:45 +0000
Message-ID: <572500.rc4238389539@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4238389539
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010164445.dTWJg00L9fgY2q0vLApn6jKR2YU5asKkHOcVWYBTfOY@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -72,7 +100,7 @@ buildGoModule rec {
>        -e "s!$out/share/kata-containers!${kata-images}/share/kata-containers!" \
>        -e "s!^virtio_fs_daemon.*!virtio_fs_daemon=\"${virtiofsd}/bin/virtiofsd\"!" \
>        -e "s!^valid_virtio_fs_daemon_paths.*!valid_virtio_fs_daemon_paths=[\"${qemu_kvm}/libexec/virtiofsd\"]!" \
> -      "$out/share/defaults/kata-containers/"*.toml
> +      "$out/share/defaults/kata-containers/runtime-rs/"configuration-*.toml

Configs are installed to `share/defaults/kata-containers/runtime-rs/`. `configuration-*.toml` deliberately skips the `configuration.toml` symlink to the default (qemu) config so `sed -i` doesn't turn it into a regular file. This rewrites the default image/virtiofsd paths to their Nix store locations.
