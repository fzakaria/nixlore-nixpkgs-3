From: "Rohan" <rohan.hart17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pijul 0.10.0 -> 0.11.0
Date: Wed, 21 Nov 2018 06:56:12 +0000
Message-ID: <50870.patch.c461fe8f8b23@nixpkgs.nixlore.dev>
In-Reply-To: <50870@nixpkgs.nixlore.dev>
References: <50870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50870/commits/c461fe8f8b2345fea3bc7dae6f0292d5760de6e0
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/pijul/default.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 7419c52c48b3..4d01f807f18e 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -4,16 +4,16 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "pijul-${version}";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchurl {
-    url = "https://pijul.org/releases/${name}.tar.gz";
-    sha256 = "1lkipcp83rfsj9yqddvb46dmqdf2ch9njwvjv8f3g91rmfjcngys";
+    url = "https://pijul.org/releases/pijul-0.11.0.tar.gz";
+    sha256 = "e60793ab124e9054c1d5509698acbae507ebb2fab5364d964067bc9ae8b6b5e5";
   };
 
-  cargoPatches = [
-    ./libpijul.patch
-  ];
+  # cargoPatches = [
+  #   ./libpijul.patch
+  # ];
 
   nativeBuildInputs = [ pkgconfig ];
 
@@ -23,13 +23,13 @@ buildRustPackage rec {
     $out/bin/pijul generate-completions --zsh > $out/share/zsh/site-functions/_pijul
     $out/bin/pijul generate-completions --fish > $out/share/fish/vendor_completions.d/pijul.fish
   '';
-
+  
   buildInputs = [ openssl libsodium ] ++ stdenv.lib.optionals stdenv.isDarwin
     (with darwin.apple_sdk.frameworks; [ Security ]);
-
+  
   doCheck = false;
-
-  cargoSha256 = "1419mlxa4p53hm5qzfd1yi2k0n1bcv8kaslls1nyx661vknhfamw";
+  
+  cargoSha256 = "1r76azmka1d76ff0ddfhzr24b0ry496qrp13945i3vs0fgzk2sdz";
 
   meta = with stdenv.lib; {
     description = "A distributed version control system";
