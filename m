From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcouchbase: tests can't run in parallel
Date: Tue, 11 Dec 2018 08:53:43 +0000
Message-ID: <51861.patch.7cadf5f76c80@nixpkgs.nixlore.dev>
In-Reply-To: <51861@nixpkgs.nixlore.dev>
References: <51861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51861/commits/7cadf5f76c802eb585a98539a7e9727f4d21662f
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

70e2b0bef065b1b turned on parallel checking for cmake
by default. This doesn't work for libcouchebase.
---
 pkgs/development/libraries/libcouchbase/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
index 2db78f822922..c4824bf7a05b 100644
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [ libevent openssl ];
 
+  # Running tests in parallel does not work
+  enableParallelChecking = false;
+
   doCheck = !stdenv.isDarwin;
 
   meta = with stdenv.lib; {
