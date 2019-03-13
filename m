From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberation_ttf: 2.00.4 -> 2.00.5
Date: Wed, 13 Mar 2019 22:23:00 +0000
Message-ID: <57604.patch.7b9e2bec5138@nixpkgs.nixlore.dev>
In-Reply-To: <57604@nixpkgs.nixlore.dev>
References: <57604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57604/commits/7b9e2bec51385c52963b6d2924731dbb9e83139a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/liberationfonts/liberation-fonts/blob/2.00.5/ChangeLog
---
 pkgs/data/fonts/redhat-liberation-fonts/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/redhat-liberation-fonts/default.nix b/pkgs/data/fonts/redhat-liberation-fonts/default.nix
index 0ee2a0c308c5..45b3e47829d8 100644
--- a/pkgs/data/fonts/redhat-liberation-fonts/default.nix
+++ b/pkgs/data/fonts/redhat-liberation-fonts/default.nix
@@ -62,14 +62,14 @@ in {
   };
   liberation_ttf_v2 = common rec {
     repo = "liberation-fonts";
-    version = "2.00.4";
+    version = "2.00.5";
     nativeBuildInputs = [ fontforge fonttools ];
     postPatch = ''
       substituteInPlace scripts/setisFixedPitch-fonttools.py --replace \
         'font = ttLib.TTFont(fontfile)' \
         'font = ttLib.TTFont(fontfile, recalcTimestamp=False)'
     '';
-    sha256 = "14bn1zlhyr4qaz5z2sx4h115pnbd41ix1vky8fxm2lx76xrjjiaa";
-    outputHash = "14c0c5n4vzd5y0hf9jkh48h12kkd8hlg94npbmv41j449g6wv6vn";
+    sha256 = "0nc2ap9c0r524yiz93bakv2xjn346f919bpnjwzfhg5har3acsz9";
+    outputHash = "0zx7h3l3wbk75haq4gkfdbhmvjrdplx4896865nq7hsknbwjn12c";
   };
 }
