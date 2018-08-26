From: "Jona Stubbe" <nixos@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] strace: check machine personalities for all non-x86 architectures
Date: Sun, 26 Aug 2018 10:10:57 +0000
Message-ID: <45643.patch.ee152d568724@nixpkgs.nixlore.dev>
In-Reply-To: <45643@nixpkgs.nixlore.dev>
References: <45643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45643/commits/ee152d56872404413e4856a3962daf248eae02da
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows strace to be built for ppc64le as well.
---
 pkgs/development/tools/misc/strace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
index 1e449d722c35..33a46e16a3ab 100644
--- a/pkgs/development/tools/misc/strace/default.nix
+++ b/pkgs/development/tools/misc/strace/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = stdenv.lib.optional libunwind.supportsHost libunwind; # support -k
 
-  configureFlags = stdenv.lib.optional (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV) "--enable-mpers=check";
+  configureFlags = stdenv.lib.optional (!stdenv.hostPlatform.isx86) "--enable-mpers=check";
 
   # fails 1 out of 523 tests with
   # "strace-k.test: failed test: ../../strace -e getpid -k ../stack-fcall output mismatch"
