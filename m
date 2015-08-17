From: "kmicu" <kmicu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefoxWrapper: switch to GStreamer 1.0
Date: Mon, 17 Aug 2015 09:32:06 +0000
Message-ID: <9293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9293
X-GitHub-Login: kmicu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wkennington@f6c1004 switched Firefox to GStreamer 1.0 by changing its
buildInput _only_, but that is not enough. We need to fix Firefox
wrappers by changing their buildInputs and set GST_PLUGIN_SYSTEM_PATH_1_0
instead of GST_PLUGIN_SYSTEM_PATH.

With above changes playing H.264/MP4 media works in firefoxWrapper and
conkerorWrapper as tested with
http://www.quirksmode.org/html5/tests/video.html and
https://soundcloud.com/immclovin33/synthetix-sundays-53-with-marko-maric-19715

It should help with #9247 cc @peti

Reviewed-by: kmicu kmicu@protonmail.ch
Tested-by: kmicu kmicu@protonmail.ch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9293
base-commit: dc8755a42cba77ea88170f8d2045338c7e06e462
