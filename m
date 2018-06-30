From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.tracker update
Date: Sat, 30 Jun 2018 00:34:16 +0000
Message-ID: <42797.rc199306588@nixpkgs.nixlore.dev>
In-Reply-To: <42797.patch.6589358664ff@nixpkgs.nixlore.dev>
References: <42797@nixpkgs.nixlore.dev> <42797.patch.6589358664ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42797#discussion_r199306588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -7,16 +7,13 @@
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${gnome3.versionBranch version}/${name}.tar.xz";
> -    sha256 = "0mp9m2waii583sjgr61m1ni6py6dry11r0rzidgvw1g4cxhn89j6";
> +    sha256 = "00k8nb8dbkjnqjk12gcs5n2cm6yny553qildsm5b2c8nfs1w16b4";
>    };
>  
> -  # https://github.com/NixOS/nixpkgs/issues/39547
> -  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ giflib ];

Apparently, this was an error in the `meson.build` https://gitlab.gnome.org/GNOME/tracker-miners/commit/02497b42bab5ff4f2f5a9c956cec0057a2adc7e5
