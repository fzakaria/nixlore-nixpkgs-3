From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix on i686
Date: Mon, 13 Feb 2017 13:02:27 +0000
Message-ID: <22717.rc100788042@nixpkgs.nixlore.dev>
In-Reply-To: <22717.rc100708589@nixpkgs.nixlore.dev>
References: <22717@nixpkgs.nixlore.dev> <22717.rc100708589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22717#discussion_r100788042
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/i386.patch b/pkgs/servers/mpd/i386.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/src/decoder/plugins/FfmpegDecoderPlugin.cxx
> +@@ -20,8 +20,8 @@
> + /* necessary because libavutil/common.h uses UINT64_C */
> + #define __STDC_CONSTANT_MACROS
> + 
> +-#include "lib/ffmpeg/Time.hxx"
> + #include "config.h"
> ++#include "lib/ffmpeg/Time.hxx"

I’m kind of done with `mpd` by now, I just stream stuff to a pulseaudio sink. No idea why I thought setting one up again was a good idea. Certainly a waste of time …
