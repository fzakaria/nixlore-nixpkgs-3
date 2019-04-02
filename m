From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] debian build: Add assertions
Date: Tue, 02 Apr 2019 11:33:08 +0000
Message-ID: <58777.patch.8ff936f6617d@nixpkgs.nixlore.dev>
In-Reply-To: <58777@nixpkgs.nixlore.dev>
References: <58777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58777/commits/8ff936f6617dd77f46580e00d088c8416fc36528
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for debugging when developing with the debBuild function.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/build-support/release/debian-build.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
index 354d929c9b65..24cdd5ba811c 100644
--- a/pkgs/build-support/release/debian-build.nix
+++ b/pkgs/build-support/release/debian-build.nix
@@ -13,6 +13,11 @@
 
 with stdenv.lib;
 
+assert builtins.isString name;
+assert builtins.isString diskImage.name;
+assert builtins.isAttrs  src;
+assert src ? version -> builtins.isString src.version;
+
 vmTools.runInLinuxImage (stdenv.mkDerivation (
 
   {
