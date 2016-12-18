From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] top-level: Only get rid of target-observing overrides when cross-compiling
Date: Sun, 18 Dec 2016 20:13:29 +0000
Message-ID: <21268.patch.e63cd62e7409@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268/commits/e63cd62e740997bef0fd4cd805b1f41f6b2d81ed
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, all overrides from the final native stage were chucked. This is
sound but caused unnecessary rebuilds. It would be tempting to just keep
all overrides, but then pkgs like gcc and binutils would not target the
correct platform--they would still target the (native) build platform. Now,
each native final stage responsibly just overrides such packages of the
target platform is that used to build the overriding packages.
---
 pkgs/stdenv/linux/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 7259a32f2d19..01c6204b6919 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -300,10 +300,12 @@ in
 
       overrides = self: super: {
         inherit (prevStage)
-          gcc-unwrapped
-          gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
+          gzip bzip2 xz bash coreutils diffutils findutils gawk
           glibc gnumake gnused gnutar gnugrep gnupatch patchelf
           attr acl paxctl zlib pcre;
+      } // lib.optionalAttrs (super.targetPlatform == localSystem) {
+        # Need to get rid of these when cross-compiling.
+        inherit (prevStage) binutils gcc-unwrapped;
       };
     };
   })
