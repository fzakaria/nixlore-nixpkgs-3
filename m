From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibcCross: add arm entry for meson flags
Date: Tue, 28 Apr 2020 21:41:09 +0000
Message-ID: <86259.patch.aa082191a090@nixpkgs.nixlore.dev>
In-Reply-To: <86259@nixpkgs.nixlore.dev>
References: <86259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86259/commits/aa082191a09047a092cd3b59d7c57f6ae156b210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes evaluation of `pkgsCross.arm-embedded.newlibCross`
in which it would produce the following error:

```
attribute 'arm' missing, at ... pkgs/stdenv/generic/make-derivation.nix:273:31
```
---
 pkgs/stdenv/generic/make-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index e6363ce42c0a..e4c0d089b2f7 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -258,6 +258,7 @@ in rec {
             # See https://mesonbuild.com/Reference-tables.html#cpu-families
             cpuFamilies = {
               aarch64  = "aarch64";
+              arm      = "arm";
               armv5tel = "arm";
               armv6l   = "arm";
               armv7l   = "arm";
