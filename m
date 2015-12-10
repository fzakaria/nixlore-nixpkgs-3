From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Thu, 10 Dec 2015 02:58:22 +0000
Message-ID: <11491.c163470496@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-163470496
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report and detailed explanation!

It turn out that cheese did  specify "deadline=1" as defaults in:

```
  $gst-plugins-good/share/gstreamer-1.0/presets/GstVP8Enc.prs
```

but it can't find the vp8enc preset in gst-plugins-good, complain with:

```
(cheese:9615): cheese-WARNING **: Can't find vp8enc preset: "Profile Realtime",
using alternate preset: "Cheese Realtime".
If you see this, make a bug report!
```

then `~/.local/share/gstreamer-1.0/presets/GstVP8Enc.prs` is used, which has `deadline=0`.

Dose cheese works fine with "Profile Realtime"?
(copy GStVP8Enc.prs from gst-plugins-good to `~/.local/share/gstreamer-1.0/presets/`)
