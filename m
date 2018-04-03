From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Tue, 03 Apr 2018 12:56:39 +0000
Message-ID: <38149.c378240113@nixpkgs.nixlore.dev>
In-Reply-To: <38149@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#issuecomment-378240113
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and it starts fine. I cannot play MP3 files, however:
```
Info <GstPbutils.DiscovererInfo object at 0x7fe9ca07a1b0 (GstDiscovererInfo at 0x15286e0)>: error: gst-core-error-quark: Your GStreamer installation is missing a plug-in. (12)
14:43:45 WARNING	URI: file:///home/jtojnar/Music/Give%20My%20Love%20To%20London/09-mother_wolf.mp3
14:43:45 WARNING	Error from element mpegaudioparse1: Internal data stream error.
14:43:45 WARNING	Debugging info:
     ../libs/gst/base/gstbaseparse.c(3611): gst_base_parse_loop (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin0/GstDecodeBin:decodebin2/GstMpegAudioParse:mpegaudioparse1:
     streaming stopped, reason not-linked (-1)
```
Maybe something to do with the move of MP3 codecs to `gst-plugins-good` I noticed in the release notes? Possibly a flag or library needs to be moved over there.

You can also test with `quodlibet` (fixed version here https://github.com/NixOS/nixpkgs/pull/38122, or just add `gobjectIntrospection` dependency) or any other player using `gst-python`.
