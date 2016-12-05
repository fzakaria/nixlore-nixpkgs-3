From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urbit: 2016-11-01 -> 0.4
Date: Mon, 05 Dec 2016 12:46:47 +0000
Message-ID: <20922.patch.b947529620b5@nixpkgs.nixlore.dev>
In-Reply-To: <20922@nixpkgs.nixlore.dev>
References: <20922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20922/commits/b947529620b5695583993fb7487a05f424e7cf61
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 0c5a8a1e46cc..e3d6d40bdac7 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -2,15 +2,14 @@
   cmake, re2c, libtool, ncurses, perl, zlib, python2, curl }:
 
 stdenv.mkDerivation rec {
-
   name = "urbit-${version}";
-  version = "2016-11-01";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
-    rev = "83a74d475772b623c81f06fa46af675d121b6263";
-    sha256 = "0hs87ilmdjwi0jjl38nga1kvc2kzfyvf999hcwx5qan8ds1qlp2a";
+    rev = "v${version}";
+    sha256 = "1ndy58ypilabf9pfkqzzl7wf6x1vr4gpvsbn30sygp2ip908q0xz";
   };
 
   buildInputs = with stdenv.lib; [
