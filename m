From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] perl: Cross-compilation isn't possible
Date: Sat, 28 Oct 2017 00:06:55 +0000
Message-ID: <30882.patch.adc0cdfae328@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/adc0cdfae328fd8e7b675843c11594e09e64eb6f
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index f7324fc6d01a..58206d57ae79 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -14,6 +14,9 @@ with lib;
 # use enableThreading = false there.
 assert enableThreading -> (stdenv ? glibc);
 
+# Perl really doesn't support cross-compilation.
+assert stdenv.buildPlatform == stdenv.hostPlatform;
+
 let
 
   libc = if stdenv.cc.libc or null != null then stdenv.cc.libc else "/usr";
