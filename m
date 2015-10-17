From: "Jude Taylor" <me@jude.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/58] fix libSystemClosure on non-darwin machines
Date: Sat, 17 Oct 2015 20:59:00 +0000
Message-ID: <10442.patch.9685b08db78b@nixpkgs.nixlore.dev>
In-Reply-To: <10442@nixpkgs.nixlore.dev>
References: <10442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10442/commits/9685b08db78b7512ba361ea0b57e57f9787e6759
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/pure-darwin/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/pure-darwin/default.nix b/pkgs/stdenv/pure-darwin/default.nix
index 1d194f90d9b8..860d2e0b54bf 100644
--- a/pkgs/stdenv/pure-darwin/default.nix
+++ b/pkgs/stdenv/pure-darwin/default.nix
@@ -6,7 +6,8 @@
 
 let
   # libSystem and its transitive dependencies. Get used to this; it's a recurring theme in darwin land
-  libSystemClosure = [
+  libSystemClosure = if system == "x86_64-darwin"
+  then [
     "/usr/lib/libSystem.dylib"
     "/usr/lib/libSystem.B.dylib"
     "/usr/lib/libobjc.A.dylib"
@@ -16,7 +17,8 @@ let
     "/usr/lib/libc++.1.dylib"
     "/usr/lib/libDiagnosticMessagesClient.dylib"
     "/usr/lib/system"
-  ];
+  ]
+  else [];
 
   fetch = { file, sha256 }: derivation ((import <nix/fetchurl.nix> {
     url = "https://dl.dropboxusercontent.com/u/2857322/${file}";
