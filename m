From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: 1.7.1 -> 1.7.5
Date: Sun, 04 Mar 2018 22:32:49 +0000
Message-ID: <36315.patch.981f179475b3@nixpkgs.nixlore.dev>
In-Reply-To: <36315@nixpkgs.nixlore.dev>
References: <36315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36315/commits/981f179475b342bc684e3e0f258d1f42a229c37e
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- Warning: no binary found that responded to help or version flags. (This warning appears even if the package isn't expected to have binaries.)
- found 1.7.5 with grep in /nix/store/6w64dajinqqnbdyb78p92wa9xy7p7bcz-harfbuzz-1.7.5
- found 1.7.5 in filename of file in /nix/store/6w64dajinqqnbdyb78p92wa9xy7p7bcz-harfbuzz-1.7.5
---
 pkgs/development/libraries/harfbuzz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 2c38387eb837..e71e69408d21 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "1.7.1";
+  version = "1.7.5";
   inherit (stdenv.lib) optional optionals optionalString;
 in
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://www.freedesktop.org/software/harfbuzz/release/harfbuzz-${version}.tar.bz2";
-    sha256 = "9645a6e83313b690602017f18d4eb2adf81f2e54c6fc4471e19331304965154e";
+    sha256 = "0qwmybi6x27zz1bj6ccay653dh35jqq0asgvp166kjk53wdlwmw4";
   };
 
   outputs = [ "out" "dev" ];
