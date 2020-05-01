From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: fix compilation with opencv 4.3
Date: Fri, 01 May 2020 06:05:46 +0000
Message-ID: <86405.rc418429508@nixpkgs.nixlore.dev>
In-Reply-To: <86405.rc418152348@nixpkgs.nixlore.dev>
References: <86405@nixpkgs.nixlore.dev> <86405.rc418152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86405#discussion_r418429508
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/opencv-4.3.patch b/pkgs/development/libraries/gstreamer/bad/opencv-4.3.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/ext/opencv/meson.build
> ++++ b/ext/opencv/meson.build
> +@@ -65,7 +65,7 @@ if opencv_found
> +     endif
> +   endforeach
> + else
> +-  opencv_dep = dependency('opencv4', version : ['>= 4.0.0', '< 4.2.0'], required : false)
> ++  opencv_dep = dependency('opencv4', version : ['>= 4.0.0', '< 4.4.0'], required : false)

Patch sent to upstream, https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/1235
