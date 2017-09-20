From: "Diego Zamboni" <diego@zzamboni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixed cyclic dependency on darwin
Date: Wed, 20 Sep 2017 09:36:40 +0000
Message-ID: <29587.patch.acc774d47379@nixpkgs.nixlore.dev>
In-Reply-To: <29587@nixpkgs.nixlore.dev>
References: <29587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29587/commits/acc774d473794214f7b9b162fa0ea9f9407d1231
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the "cycle detected in the references of" error when building
on darwin. The fix is based on the solution in issue #18131.
---
 pkgs/shells/elvish/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index d99add35af36..e437a68c0d1a 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -4,6 +4,10 @@ buildGoPackage rec {
   name = "elvish-${version}";
   version = "0.10.1";
 
+  postInstall = stdenv.lib.optionalString (stdenv.isDarwin) ''
+    install_name_tool -delete_rpath $out/lib $bin/bin/elvish
+  '';
+
   goPackagePath = "github.com/elves/elvish";
 
   src = fetchFromGitHub {
