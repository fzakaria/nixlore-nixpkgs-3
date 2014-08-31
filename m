From: "Philip Horger" <campadrenalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hawkthorne: Eliminate trailing whitespace in patch file
Date: Sun, 31 Aug 2014 06:53:39 +0000
Message-ID: <3887.patch.002bc755ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <3887@nixpkgs.nixlore.dev>
References: <3887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3887/commits/002bc755ea4ffcf46489ad2ef5b5a4f13ac7aa56
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hawkthorne/makefile.patch | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/hawkthorne/makefile.patch b/pkgs/games/hawkthorne/makefile.patch
index 3ea231af133e..22964bdd3df2 100644
--- a/pkgs/games/hawkthorne/makefile.patch
+++ b/pkgs/games/hawkthorne/makefile.patch
@@ -3,13 +3,13 @@ index 55eb817..f3406aa 100644
 --- a/Makefile
 +++ b/Makefile
 @@ -18,10 +18,14 @@ endif
- 
+
  tilemaps := $(patsubst %.tmx,%.lua,$(wildcard src/maps/*.tmx))
- 
+
 -maps: $(tilemaps)
 -
  love: build/hawkthorne.love
- 
+
 +shebang: build/hawkthorne.love
 +	cat <(echo '#!/usr/bin/env love') build/hawkthorne.love > build/hawkthorne
 +	chmod +x build/hawkthorne
@@ -22,7 +22,7 @@ index 55eb817..f3406aa 100644
 @@ -30,6 +34,12 @@ build/hawkthorne.love: $(tilemaps) src/*
  run: $(tilemaps) $(LOVE)
  	$(LOVE) src
- 
+
 +check: test
 +
 +install: shebang
@@ -31,4 +31,4 @@ index 55eb817..f3406aa 100644
 +
  src/maps/%.lua: src/maps/%.tmx bin/tmx2lua
  	bin/tmx2lua $<
- 
+
