From: "Viktor Kleen" <viktor@kleen.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpatch: should use the buildPackages patchutils
Date: Sun, 26 Aug 2018 17:41:22 +0000
Message-ID: <45655.patch.b668a5f93877@nixpkgs.nixlore.dev>
In-Reply-To: <45655@nixpkgs.nixlore.dev>
References: <45655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45655/commits/b668a5f93877e3d0f65ace62df9f8f7f0477cc45
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crossbuilding packages using fetchpatch fails because fetchpatch tries to use
the target's patchutils.
---
 pkgs/build-support/fetchpatch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index 89d72f512f7f..42f3895a84ff 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -5,7 +5,8 @@
 # stripLen acts as the -p parameter when applying a patch.
 
 { lib, fetchurl, buildPackages }:
-{ stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], revert ? false, ... }@args:
+let patchutils = buildPackages.patchutils;
+in { stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], revert ? false, ... }@args:
 
 fetchurl ({
   postFetch = ''
