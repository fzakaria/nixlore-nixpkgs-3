From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SRT support for gstreamer
Date: Wed, 23 Jan 2019 04:03:12 +0000
Message-ID: <54380.c456662082@nixpkgs.nixlore.dev>
In-Reply-To: <54380@nixpkgs.nixlore.dev>
References: <54380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54380#issuecomment-456662082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I cannot seem to find the decode plug-in:

```ShellSession
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/31981d2cd9ae4eb3bf77e3fb904f0e8b45ea828d.tar.gz --pure -p gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly --run "gst-launch-1.0 srtclientsrc uri=srt://127.0.0.1:5000 ! decodebin ! autovideosink"
Setting pipeline to PAUSED ...
Pipeline is live and does not need PREROLL ...
Setting pipeline to PLAYING ...
New clock: GstSystemClock
Missing element: H.264 decoder
ERROR: from element /GstPipeline:pipeline0/GstDecodeBin:decodebin0: Your GStreamer installation is missing a plug-in.
Additional debug info:
../gst/playback/gstdecodebin2.c(4640): gst_decode_bin_expose (): /GstPipeline:pipeline0/GstDecodeBin:decodebin0:
no suitable plugins found:
Missing decoder: H.264 (video/x-h264, stream-format=(string)byte-stream, alignment=(string)nal, parsed=(boolean)true)

Execution ended after 0:00:00.154163330
Setting pipeline to PAUSED ...
Setting pipeline to READY ...
Setting pipeline to NULL ...
Freeing pipeline ...
```

The server side seems to run without a hitch.
