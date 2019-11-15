From: "Stefan Rohrbacher" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] deleted extra whitespaces
Date: Fri, 15 Nov 2019 11:21:06 +0000
Message-ID: <73452.patch.e0b3849ca061@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/e0b3849ca0618740fee8b427b09ab495835f095f
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tensorman/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
index 24ae71147c2e..1a344ce3cace 100644
--- a/pkgs/tools/misc/tensorman/default.nix
+++ b/pkgs/tools/misc/tensorman/default.nix
@@ -4,12 +4,13 @@ rustPlatform.buildRustPackage rec {
   pname = "tensorman-${version}";
   version = "0.1.0";
 
- src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "tensorman";
-    rev = version;
-    sha256 = "0ywb53snvymmwh10hm6whckz7dwmpqa4rxiggd24y178jdfrm2ns";
+src = fetchFromGitHub {
+  owner = "pop-os";
+  repo = "tensorman";
+  rev = version;
+  sha256 = "0ywb53snvymmwh10hm6whckz7dwmpqa4rxiggd24y178jdfrm2ns";
 };
+
 buildInputs = [ pkgconfig openssl ];
 cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";
 
@@ -18,6 +19,6 @@ cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";
     homepage = "https://github.com/pop-os/tensorman/";
     license = stdenv.lib.licenses.gpl3;
     platforms =  [ "x86_64-linux" ];
-    maintainers = [ "thefenriswolf" ];
+    maintainers = with maintainers; [ thefenriswolf ];
   };
 }
