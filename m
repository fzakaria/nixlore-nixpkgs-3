From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa: lock down zoneinfo-compiled dependency
Date: Sun, 25 Sep 2016 09:34:06 +0000
Message-ID: <18947.patch.ce2832c1d583@nixpkgs.nixlore.dev>
In-Reply-To: <18947@nixpkgs.nixlore.dev>
References: <18947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18947/commits/ce2832c1d58342bb7ffc1ee8e59934d98b1ab53c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/exa/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
index 0e3922d2928a..01864d0c2790 100644
--- a/pkgs/tools/misc/exa/default.nix
+++ b/pkgs/tools/misc/exa/default.nix
@@ -6,9 +6,7 @@ buildRustPackage rec {
   name = "exa-${version}";
   version = "2016-04-20";
 
-  # NOTE: There is an impurity caused by `exa` depending on
-  # https://github.com/rust-datetime/zoneinfo-compiled.git
-  depsSha256 = "0qsqkgc1wxigvskhaamgfp5pyc2kprsikhcfccysgs07w44nxkd0";
+  depsSha256 = "1s3l6pwlvq2siplhpx54z4dnsgici04cgrl53ml1a1d7aqx6nlly";
 
   src = fetchFromGitHub {
     owner = "ogham";
@@ -17,6 +15,17 @@ buildRustPackage rec {
     sha256 = "136yxi85m50vwmqinr1wnd0h29n5yjykqqqk9ibbcmmhx8sqhjzf";
   };
 
+  # This should be revisited, when upgrading exa!
+  # To avoid impurity and breakage when updating rustPlatform, set this dependency to a fixed revision.
+  # sandbox builds still break, because cargo tries to update git, however depsSha256 should be stable now.
+  cargoUpdateHook = ''
+    substituteInPlace Cargo.toml \
+      --replace 'git = "https://github.com/rust-datetime/zoneinfo-compiled.git"' \
+                'git = "https://github.com/rust-datetime/zoneinfo-compiled.git"
+rev="f56921ea5e9f7cf065b1480ff270a1757c1f742f"'
+  '';
+
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ openssl zlib ];
 
