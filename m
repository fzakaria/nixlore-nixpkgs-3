From: "Ji-Haeng Huh" <jhhuh.note@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yasr: synthensizer defaults to eflite
Date: Sat, 25 Feb 2017 21:34:12 +0000
Message-ID: <23188.patch.77ee6e406ec1@nixpkgs.nixlore.dev>
In-Reply-To: <23188@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188/commits/77ee6e406ec17b9da662c49f56f82d39e23e341c
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/yasr/30_conf | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/audio/yasr/30_conf b/pkgs/applications/audio/yasr/30_conf
index b3cde1236205..98e959f55f31 100644
--- a/pkgs/applications/audio/yasr/30_conf
+++ b/pkgs/applications/audio/yasr/30_conf
@@ -1,22 +1,18 @@
-Index: yasr/yasr.conf
-===================================================================
---- yasr.orig/yasr.conf	2008-01-31 14:01:50.000000000 +0100
-+++ yasr/yasr.conf	2012-01-28 21:43:09.027710410 +0100
-@@ -55,13 +55,13 @@ cursor tracking=full
- #synthesizer=doubletalk
- #synthesizer=bns
- #synthesizer=apollo
--synthesizer=emacspeak server
--#synthesizer=speech dispatcher
-+#synthesizer=emacspeak server
-+synthesizer=speech dispatcher
+diff --git a/yasr.conf b/yasr.conf
+index 1e07fc6..72f5922 100644
+--- a/yasr.conf
++++ b/yasr.conf
+@@ -59,11 +59,11 @@ synthesizer=emacspeak server
+ #synthesizer=speech dispatcher
  #synthesizer port=S0
  #synthesizer port=l0
 -synthesizer port=|/usr/local/bin/eflite
-+#synthesizer port=|/usr/local/bin/eflite
++synthesizer port=|eflite
  # Below line appropriate for Speech Dispatcher in its default configuration
--#synthesizer port=127.0.0.1:6560
-+synthesizer port=127.0.0.1:6560
+ #synthesizer port=127.0.0.1:6560
  key echo=off
- shell=/bin/bash
+-shell=/bin/bash
++shell=/bin/sh
  special=off
+ up and down arrows=speak line
+ DisableKey=6925
