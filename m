From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-mpv: 0.13 -> 0.16
Date: Sun, 16 Jun 2019 01:30:25 +0000
Message-ID: <63179.rc294064276@nixpkgs.nixlore.dev>
In-Reply-To: <63179.rc294062640@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev> <63179.rc294062640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179#discussion_r294064276
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-mpv/no-appdata-validate.patch b/pkgs/applications/video/gnome-mpv/no-appdata-validate.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/data/meson.build
> +@@ -41,11 +41,6 @@ configure_file(
> +   install_dir: join_paths(get_option('datadir'), 'dbus-1', 'services')
> + )
> + 
> +-appstream_util = find_program('appstream-util', required: false)
> +-if appstream_util.found()
> +-  test('Validate appstream file', appstream_util, args: ['validate', appdata])

That's much cleaner, thanks. Updated.
