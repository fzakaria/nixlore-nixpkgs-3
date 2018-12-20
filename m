From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-workhorse: migrate to using buildGoPackage
Date: Thu, 20 Dec 2018 18:14:50 +0000
Message-ID: <52581.patch.c59644c22fe1@nixpkgs.nixlore.dev>
In-Reply-To: <52581@nixpkgs.nixlore.dev>
References: <52581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52581/commits/c59644c22fe1dd324047e400e49df8a2a33a80d8
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 .../gitlab/gitlab-workhorse/default.nix       | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
index b0d282e8799c..d880e75151bf 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, fetchFromGitLab, git, go }:
+{ stdenv, lib, fetchFromGitLab, buildGoPackage }:
 
-stdenv.mkDerivation rec {
-  name = "gitlab-workhorse-${version}";
+with lib;
 
+buildGoPackage rec {
+  name = "gitlab-workhorse-${version}";
   version = "7.1.3";
 
   src = fetchFromGitLab {
@@ -11,12 +12,20 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "1r75jj0xb4jv5fq2ihxk0vlv43gsk523zx86076mwph1g75gi1nz";
   };
-
-  buildInputs = [ git go ];
+  goPackagePath = "gitlab.com/gitlab-org/gitlab-workhorse";
 
   patches = [ ./remove-hardcoded-paths.patch ];
 
-  makeFlags = [ "PREFIX=$(out)" "VERSION=${version}" ];
+  buildPhase = ''
+    cd go/src/${goPackagePath}
+    make VERSION=${version}
+  '';
+
+  installPhase = ''
+    for b in gitlab-*; do
+      install -Dm555 $b $bin/bin/$b
+    done
+  '';
 
   meta = with stdenv.lib; {
     homepage = http://www.gitlab.com/;
