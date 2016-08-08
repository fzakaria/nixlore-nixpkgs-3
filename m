From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: byzanz fails to record video
Date: Mon, 08 Aug 2016 20:42:06 +0000
Message-ID: <17599.c238370278@nixpkgs.nixlore.dev>
In-Reply-To: <17599@nixpkgs.nixlore.dev>
References: <17599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17599#issuecomment-238370278
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More workarounds:

Add the following packages to `environment.systemPackages`:

```
gst_all_1.gstreamer
gst_all_1.gst-plugins-base
gst_all_1.gst-plugins-bad
gst_all_1.gst-plugins-good
gst_all_1.gst-plugins-ugly
gst_all_1.gst-libav
xorg.xwininfo  # for getting the window XID
```

Run byzanz like this:

```
export GST_PLUGIN_PATH=/run/current-system/sw/lib/gstreamer-1.0
byzanz-record test.ogg
```

I couldn't get webm recording to work ("Internal data flow error").

Last time I did some recording I used `gst-launch-1.0 ximagesrc xid=$XID use-damage=0 ! videoconvert ! queue ! vp8enc ! mux. webmmux name=mux ! filesink location=test.webm`
