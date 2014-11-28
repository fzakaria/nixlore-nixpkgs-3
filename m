From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skarnet: Invoke compile as 'cc' for wider support.
Date: Fri, 28 Nov 2014 19:20:39 +0000
Message-ID: <5168.patch.a61293e65938@nixpkgs.nixlore.dev>
In-Reply-To: <5168@nixpkgs.nixlore.dev>
References: <5168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5168/commits/a61293e65938518f05a92459c5ef9213bd7826cb
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin stdenv uses clang, which can be invoked as 'cc' but not 'gcc'.
---
 pkgs/development/tools/build-managers/skarnet/setup-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/build-managers/skarnet/setup-hook.sh b/pkgs/development/tools/build-managers/skarnet/setup-hook.sh
index 1c5c7efd4085..e9cd02a4e7e6 100644
--- a/pkgs/development/tools/build-managers/skarnet/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/skarnet/setup-hook.sh
@@ -16,6 +16,11 @@ skarnetConfigure() {
   > conf-install-library.so  printf "$out/lib"
   > conf-install-sysdeps     printf "$out/sysdeps"
 
+  # use generic 'cc' to support both gcc and clang (darwin) stdenvs
+  for file in conf-cc conf-dynld conf-ld; do
+    substituteInPlace $file --replace gcc cc
+  done
+
   # let nix builder strip things, cross-platform
   truncate --size 0 conf-stripbins conf-striplibs
 
