From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: 5.94 -> 5.961
Date: Thu, 15 Nov 2018 17:18:47 +0000
Message-ID: <50414.patch.29a0a6c6a73f@nixpkgs.nixlore.dev>
In-Reply-To: <50414@nixpkgs.nixlore.dev>
References: <50414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50414/commits/29a0a6c6a73f88e55bf4593208937b1f31cae11f
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/reaper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index 28aaf8a5354f..749163893905 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -12,8 +12,8 @@ let
     src = fetchFromGitHub {
       owner = "justinfrankel";
       repo = "WDL";
-      rev = "e87f5bdee7327b63398366fde6ec0a3f08bf600d";
-      sha256 = "147idjqc6nc23w9krl8a9w571k5jx190z3id6ir6cr8zsx0lakdb";
+      rev = "cb89dc81dc5cbc13a8f1b3cda38a204e356d4014";
+      sha256 = "0m19dy4r0i21ckypzfhpfjm6sh00v9i088pva7hhhr4mmrbqd0ms";
     };
 
     nativeBuildInputs = [ pkgconfig ];
@@ -31,11 +31,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "reaper-${version}";
-  version = "5.94";
+  version = "5.961";
 
   src = fetchurl {
     url = "https://www.reaper.fm/files/${stdenv.lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_x86_64.tar.xz";
-    sha256 = "16g5q12wh1cfbl9wq03vb7vpsd870k7i7883z0wn492x7y9syz8z";
+    sha256 = "0lnpdnxnwn7zfn8slivkp971ll9qshgq7y9gcfrk5829z94df06i";
   };
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
