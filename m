From: "Casey Ransom" <cransom@referentiallabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netdata: 1.7.0 -> 1.8.0
Date: Wed, 18 Oct 2017 19:06:39 +0000
Message-ID: <30550.patch.9a99b2b55455@nixpkgs.nixlore.dev>
In-Reply-To: <30550@nixpkgs.nixlore.dev>
References: <30550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30550/commits/9a99b2b554556cc9a8b2360b15b8f92488e3bdf9
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index ed177820b644..9a8443310596 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,18 +1,18 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid }:
+{ stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid, libcap }:
 
 stdenv.mkDerivation rec{
-  version = "1.7.0";
+  version = "1.8.0";
   name = "netdata-${version}";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "firehol";
     repo = "netdata";
-    sha256 = "1fv01jnbgwbafsxavlji90zdqizn8m4nfg9ivc4sbi05j036bg6n";
+    sha256 = "1kc6fzzfkfzz3yxy663s7ydq5kn6i6nvaycav8s0sa9k1wkpj3fv";
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
-  buildInputs = [ zlib libuuid ];
+  buildInputs = [ zlib libuuid libcap ];
 
   # Allow UI to load when running as non-root
   patches = [ ./web_access.patch ];
