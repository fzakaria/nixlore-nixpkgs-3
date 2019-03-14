From: "Ihar Hrachyshka" <ihar@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: fix golang support
Date: Thu, 14 Mar 2019 18:49:19 +0000
Message-ID: <57656.patch.afc7f5264c96@nixpkgs.nixlore.dev>
In-Reply-To: <57656@nixpkgs.nixlore.dev>
References: <57656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57656/commits/afc7f5264c9636a7abd0b7dd8a600989881c9b24
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would have the fix released in an official tarball and we
would pick it up in nixpkgs but since there was no new release of the
tool in the last three years, and the issue that asks to release a new
version is open for at least two years now, it's probably better to not
wait for this to happen and cherry-pick the fix.
---
 pkgs/development/tools/misc/patchelf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 77d03f299f4a..af4858b99618 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -8,6 +8,13 @@ stdenv.mkDerivation rec {
     sha256 = "a0f65c1ba148890e9f2f7823f4bedf7ecad5417772f64f994004f59a39014f83";
   };
 
+  patches = [
+    (fetchurl {
+      url = "https://github.com/NixOS/patchelf/commit/52ab908394958a2a5d0476e306e2cad4da4fdeae.patch";
+      sha256 = "1mwnjmd2gfyk6mmqnwd3h7810capj74pfxb16p2xk7vap0375sr8";
+    })
+  ];
+
   setupHook = [ ./setup-hook.sh ];
 
   doCheck = false; # fails 8 out of 24 tests, problems when loading libc.so.6
