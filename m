From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] midori: build with webkit2 to support GTK+2 plugins
Date: Thu, 26 Dec 2013 12:30:46 +0000
Message-ID: <1412.patch.f53a8b214dbf@nixpkgs.nixlore.dev>
In-Reply-To: <1412@nixpkgs.nixlore.dev>
References: <1412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1412/commits/f53a8b214dbf5d94858e3213d72f86699b5ce1aa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/midori/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/midori/default.nix b/pkgs/applications/networking/browsers/midori/default.nix
index 791725272a93..e8d0f4f5baae 100644
--- a/pkgs/applications/networking/browsers/midori/default.nix
+++ b/pkgs/applications/networking/browsers/midori/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = ''
-    -DUSE_GTK3=1
+    -DHALF_BRO_INCOM_WEBKIT2=ON
     -DUSE_ZEITGEIST=OFF
   '';
 
