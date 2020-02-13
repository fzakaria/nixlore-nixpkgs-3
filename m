From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] iwd: drop systemd dep, not needed when specifying config flags too
Date: Thu, 13 Feb 2020 01:14:58 +0000
Message-ID: <79961.patch.54f35e4e40c4@nixpkgs.nixlore.dev>
In-Reply-To: <79961@nixpkgs.nixlore.dev>
References: <79961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79961/commits/54f35e4e40c4a42982f20309d70f8279893ea73a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only used to guess if systemd-y bits should be installed,
which we manually specify already.  So drop unneeded dep.
---
 pkgs/os-specific/linux/iwd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
index 85dc6a1ba0c4..5c7645921bc2 100644
--- a/pkgs/os-specific/linux/iwd/default.nix
+++ b/pkgs/os-specific/linux/iwd/default.nix
@@ -8,7 +8,6 @@
 , docutils
 , readline
 , python3Packages
-, systemd
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +31,6 @@ stdenv.mkDerivation rec {
     ell
     python3Packages.python
     readline
-    systemd
   ];
 
   pythonPath = [
