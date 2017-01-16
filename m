From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quodlibet: Could not create default GStreamer pipeline
Date: Mon, 16 Jan 2017 13:22:19 +0000
Message-ID: <21927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21927
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempting to play any music file brings up an error popup:
```
Output Error

GStreamer output pipeline could not be initialized. The pipeline might be invalid, or the device may be in use. Check the player preferences.
```
quodlibet stderr:
```
deepfire@andromedae:~/Music$ quodlibet
** Message: pygobject_register_sinkfunc is deprecated (GstObject)
W: Could not import python-gpod, iPod support disabled.
W: Couldn't connect to a device backend.
W: No device backend, Media Devices browser disabled.
W: Could not import python-feedparser. Audio Feeds browser disabled.
0:00:00.476201940  2002      0x2190190 ERROR           GST_PIPELINE ./grammar.y:661:priv_gst_parse_yyparse: no element "autoaudiosink"
0:00:00.476234362  2002      0x2190190 ERROR           GST_PIPELINE ./grammar.y:929:priv_gst_parse_launch: Unrecoverable syntax error while parsing pipeline autoaudiosink
W: Invalid GStreamer output pipeline, trying default.
0:00:00.476314911  2002      0x2190190 ERROR           GST_PIPELINE ./grammar.y:661:priv_gst_parse_yyparse: no element "autoaudiosink"
0:00:00.476325363  2002      0x2190190 ERROR           GST_PIPELINE ./grammar.y:929:priv_gst_parse_launch: Unrecoverable syntax error while parsing pipeline autoaudiosink
W: Could not create default GStreamer pipeline.
```

Removal of `~/.quodlibet`, `~/.gstreamer-*` doesn't help.

### Steps to reproduce
1. `nix-env -i quodlibet`
2. initiate playback of any audio file.

## Technical details

* System: 17.03.git.4488203 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03.git.4488203d0c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21927
