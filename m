From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Sat, 26 Oct 2019 14:18:40 +0000
Message-ID: <71002.rc339301788@nixpkgs.nixlore.dev>
In-Reply-To: <71002.patch.6298195be6af@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev> <71002.patch.6298195be6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#discussion_r339301788
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mythtv/disable-os-detection.patch b/pkgs/applications/video/mythtv/disable-os-detection.patch
> @@ -0,0 +1,51 @@
> [...]
> ++++ b/configure	2019-10-26 11:54:01.920776490 +0200
> +@@ -6642,29 +6642,29 @@
> +     require libXinerama X11/extensions/Xinerama.h XineramaQueryExtension -lXinerama
> +     require libXext "X11/Xdefs.h X11/Xlib.h X11/extensions/Xext.h" XMissingExtension -lXext
> +     if enabled xnvctrl; then
> +-        case $target_os in
> +-            linux)
> ++#        case $target_os in

An option would be to simply delete the commented lines instead of commenting them out.
