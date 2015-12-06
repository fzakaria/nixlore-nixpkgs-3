From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Sun, 06 Dec 2015 21:45:24 +0000
Message-ID: <11491.c162350406@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-162350406
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A gstreamer pipeline for testing:

```
gst-launch-1.0 -e webmmux name=mux ! filesink location=test.webm v4l2src ! video/x-raw,width=1280,height=720 ! videoconvert ! vp8enc ! queue ! mux. autoaudiosrc ! audio/x-raw,rate=44100 ! vorbisenc ! queue ! mux.
```

And a complete command line, with nix-shell wrapping:

```
nix-shell -p gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly less -I nixpkgs=. --run "gst-launch-1.0 -e webmmux name=mux ! filesink location=test.webm v4l2src ! video/x-raw,width=1280,height=720 ! videoconvert ! vp8enc ! queue ! mux. autoaudiosrc ! audio/x-raw,rate=44100 ! vorbisenc ! queue ! mux."
```

The above works just fine in gstreamer 1.4, but has performance issues in gstreamer 1.6 ("Dropped N samples" after a few seconds).

What do do? Ignore it and merge? I don't know what we as packagers (downstreams) can do here...
