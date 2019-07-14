From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sun, 14 Jul 2019 17:54:06 +0000
Message-ID: <64705.c511222707@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511222707
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse If you still want to try it out, you can use this patch in the nix expression:
```patch
From 0bf70a56b6a8597a6e30e9dbf7ef061f4bc17936 Mon Sep 17 00:00:00 2001
From: MetaDark <kira.bruneau@gmail.com>
Date: Sun, 14 Jul 2019 13:52:48 -0400
Subject: [PATCH] custom magic number

---
 src/protontricks/steam.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/protontricks/steam.py b/src/protontricks/steam.py
index d70c416..eabcb96 100644
--- a/src/protontricks/steam.py
+++ b/src/protontricks/steam.py
@@ -310,7 +310,7 @@ def find_steam_proton_app(steam_path, steam_apps, appid=None):
     # ```
     # proton_316_beta..appid.
     # ```
-    appid_regex = "({name_ascii}0002617070696400)([a-z0-9]{{8}})".format(
+    appid_regex = "({name_ascii}00080070726f746f)([a-z0-9]{{8}})".format(
         name_ascii=str(binascii.hexlify(bytes(name, "utf-8")), "utf-8")
     )
     # The second group contains the App ID as a 32-bit integer in little-endian
-- 
2.22.0
```
