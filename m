From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:52:55 +0000
Message-ID: <38149.rc178446799@nixpkgs.nixlore.dev>
In-Reply-To: <38149.r108507198@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.r108507198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446799
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/fix_install_dir.patch b/pkgs/development/libraries/gstreamer/base/fix_install_dir.patch
> @@ -0,0 +1,100 @@
> [...]
> +--- a/gst-libs/gst/video/meson.build
> ++++ b/gst-libs/gst/video/meson.build
> +@@ -89,7 +89,7 @@ gstvideo_h = custom_target('gstvideoenum_h',
> +   output : 'video-enumtypes.h',
> +   input : video_mkenum_headers,
> +   install : true,
> +-  install_dir : 'include/gstreamer-1.0/gst/video/',
> ++  install_dir : get_option('includedir') + '/gstreamer-1.0/gst/video',

`join_paths` should be used here for maximum upstreamability.
