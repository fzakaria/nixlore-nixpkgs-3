From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] ed: Fix executable name
Date: Sat, 28 Oct 2017 00:06:58 +0000
Message-ID: <30882.patch.7419128a322e@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/7419128a322e0a5f85b8988705cc0a9d7ab20e91
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7bdacad8b39568611e84da5aa3b37e4e70641012 broke the `ed` derivation for
cross-compilation, making it install ed with,

    install -m 755 ./ed "/nix/store/$hash-ed-1.14.2x86_64-unknown-linux-gnu-/bin/ed"

Clearly this is nonsense.
---
 pkgs/applications/editors/ed/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
index 832dc3c0e799..3ee9188f1268 100644
--- a/pkgs/applications/editors/ed/default.nix
+++ b/pkgs/applications/editors/ed/default.nix
@@ -11,10 +11,19 @@ stdenv.mkDerivation (rec {
     sha256 = "1nqhk3n1s1p77g2bjnj55acicsrlyb2yasqxqwpx0w0djfx64ygm";
   };
 
+  unpackCmd = "tar --lzip -xf";
+
   nativeBuildInputs = [ lzip ];
 
   doCheck = true; # not cross;
 
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  configureFlags = [
+    "--exec-prefix=${stdenv.cc.targetPrefix}"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
   meta = {
     description = "An implementation of the standard Unix editor";
 
