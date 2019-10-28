From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] telepathy-mission-control: propagate required dependencies
Date: Mon, 28 Oct 2019 01:45:16 +0000
Message-ID: <72133.patch.3949c5bfd7f7@nixpkgs.nixlore.dev>
In-Reply-To: <72133@nixpkgs.nixlore.dev>
References: <72133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72133/commits/3949c5bfd7f719bfa24c22fe8a9096b1cf1aab2f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telepathy/mission-control/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
index 6d82f86b7519..b99d0c2a1661 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/mission-control/default.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    telepathy-glib
     python3
   ]; # ToDo: optional stuff missing
 
@@ -28,6 +27,10 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
+  propagatedBuildInputs = [
+    telepathy-glib
+  ];
+
   doCheck = true;
 
   preFixup = ''
