From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 12:45:08 +0000
Message-ID: <56046.rc258022439@nixpkgs.nixlore.dev>
In-Reply-To: <56046.patch.c2a1d01a4b4b@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.patch.c2a1d01a4b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258022439
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> +  PKG_CONFIG_UDEV_UDEVDIR = "${placeholder "out"}/lib/udev";
> +
> +  meta = with stdenv.lib; {
> +    description = "Thunderbolt 3 device management daemon";
> +    homepage = https://gitlab.freedesktop.org/bolt/bolt;
> +    repositories.git = https://gitlab.freedesktop.org/bolt/bolt.git;

Do we even use `meta.repositories` any more? In a very brief search I could only find that it was used by `nixpkgs-monitor` which is defunct now.
