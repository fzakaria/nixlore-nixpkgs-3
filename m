From: "ccellado" <annplague@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deadbeef 1.8.0 --> 1.8.2 : ./fix-wildmidi.patch disabled; needs testing
Date: Tue, 25 Feb 2020 08:21:45 +0000
Message-ID: <81010.patch.f49098c66b39@nixpkgs.nixlore.dev>
In-Reply-To: <81010@nixpkgs.nixlore.dev>
References: <81010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81010/commits/f49098c66b390d8dc58b01258f2addc7cf3e226d
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
index a6ca5b3639da..3fb463e1d4ec 100644
--- a/pkgs/applications/audio/deadbeef/default.nix
+++ b/pkgs/applications/audio/deadbeef/default.nix
@@ -59,21 +59,21 @@ assert remoteSupport -> curl != null;
 
 stdenv.mkDerivation rec {
   pname = "deadbeef";
-  version = "1.8.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "DeaDBeeF-Player";
     repo = "deadbeef";
     rev = version;
-    sha256 = "126i5qlkpv7pvi1mmc9y0jhqs6jjspsj7j615n2ddvsb2jsps81c";
+    sha256 = "016wwnh5jqdcfxn1ff6in5dz73c3gdhh3fva8inq7sc3vzdz5khj";
   };
 
-  patches = [
+  #patches = [
     # Fix broken symbol name
     # https://github.com/NixOS/nixpkgs/pull/59187#issuecomment-480977993
     # will be fixed in deadbeef 1.8.1
-    ./fix-wildmidi.patch
-  ];
+  #  ./fix-wildmidi.patch
+  #];
 
   buildInputs = with stdenv.lib; [ jansson ]
     ++ optional gtk2Support gtk2
