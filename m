From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:13:31 +0000
Message-ID: <38149.rc178446267@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.40b4b87cc43c@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.40b4b87cc43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/ges/fix_pkgconfig_includedir.patch b/pkgs/development/libraries/gstreamer/ges/fix_pkgconfig_includedir.patch
> @@ -0,0 +1,13 @@
> +diff --git a/pkgconfig/meson.build b/pkgconfig/meson.build
> +index a612b21b..4f25ba0f 100644
> +--- a/pkgconfig/meson.build
> ++++ b/pkgconfig/meson.build
> +@@ -3,7 +3,7 @@ pkgconf = configuration_data()
> + pkgconf.set('prefix', get_option('prefix'))
> + pkgconf.set('exec_prefix', '${prefix}')
> + pkgconf.set('libdir', '${prefix}/@0@'.format(get_option('libdir')))

The `libdir` needs the same fix as `includedir`.
