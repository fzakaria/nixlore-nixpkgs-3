From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cheese can't find the vp8enc preset in gst-plugins-good
Date: Fri, 11 Dec 2015 12:39:00 +0000
Message-ID: <11634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11634
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported by @bjornfor in #11491,
cheese use the vp8enc element for realtime encoding, and specified `deadline=1`
in [Profile Realtime] of the GstVP8Enc.prs file from `gst-plugins-good`.

but, can't find it when running, warn with:

```
(cheese:9615): cheese-WARNING **: Can't find vp8enc preset: "Profile Realtime",
using alternate preset: "Cheese Realtime".
If you see this, make a bug report!
```

then, a user GstVP8Enc.prs preset will be created in `~/.local/share/gstreamer-1.0/presets`
with `deadline=0`, which will give poor recordings.

It seems that gstreamer only search system presets under:
`$gstreamer/share/gstreamer-1.0/presets`
and cheese don't modify parameters when creating the fallback user profile.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11634
