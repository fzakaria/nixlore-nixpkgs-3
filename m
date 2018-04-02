From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Mon, 02 Apr 2018 15:29:20 +0000
Message-ID: <38149.rc178568595@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.40b4b87cc43c@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.40b4b87cc43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178568595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/fix_pkgconfig_includedir.patch b/pkgs/development/libraries/gstreamer/base/fix_pkgconfig_includedir.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/pkgconfig/meson.build
> +@@ -2,8 +2,8 @@ pkgconf = configuration_data()
> + 
> + pkgconf.set('prefix', get_option('prefix'))
> + pkgconf.set('exec_prefix', '${prefix}')
> +-pkgconf.set('libdir', '${prefix}/@0@'.format(get_option('libdir')))
> +-pkgconf.set('includedir', '${prefix}/@0@'.format(get_option('includedir')))
> ++pkgconf.set('libdir', get_option('libdir'))

This path being non-absolute is causing the webkitgtk failure, most likely.
