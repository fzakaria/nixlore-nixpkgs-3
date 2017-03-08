From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cheese can't find the vp8enc preset in gst-plugins-good
Date: Wed, 08 Mar 2017 17:07:22 +0000
Message-ID: <11634.c285102605@nixpkgs.nixlore.dev>
In-Reply-To: <11634@nixpkgs.nixlore.dev>
References: <11634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11634#issuecomment-285102605
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After clearing ```~/.local/share/gstreamer-1.0``` and starting cheese two times:

```
$ cheese
(cheese:15094): Gtk-WARNING **: Theme parsing error: cheese.css:7:35: The style property GtkScrollbar:min-slider-length is deprecated and shouldn't be used anymore. It will be removed in a future version
** (cheese:15094): WARNING **: cheese-window.vala:1121: gnome-video-effects is not installed.
(cheese:15094): cheese-WARNING **: Can't find vp8enc preset: "Profile Realtime", using alternate preset: "Cheese Realtime". If you see this, make a bug report!
** (cheese:15094): WARNING **: arnr-type is a no-op since control has been deprecated in libvpx
** (cheese:15094): WARNING **: arnr-type is a no-op since control has been deprecated in libvpx
```

So looks like an issue still.
