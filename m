From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singularity: add checkPhase added correct checkPhase, but fails to run correctly in nixpkgs
Date: Fri, 22 Jun 2018 13:59:32 +0000
Message-ID: <42374.patch.eb148c5c7cb6@nixpkgs.nixlore.dev>
In-Reply-To: <42374@nixpkgs.nixlore.dev>
References: <42374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42374/commits/eb148c5c7cb6d3eedf9bae17fa7bc5ac35424017
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/singularity/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
index b6f4a5976e44..ed4f092d30de 100644
--- a/pkgs/applications/virtualization/singularity/default.nix
+++ b/pkgs/applications/virtualization/singularity/default.nix
@@ -51,7 +51,9 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook makeWrapper ];
-  buildInputs = [ coreutils gnugrep python e2fsprogs which gnutar squashfsTools gzip gnused curl utillinux libarchive file ];
+  buildInputs = [ coreutils gnugrep python e2fsprogs which gnutar squashfsTools gzip gnused curl utillinux libarchive file];
+
+  installCheckTarget = "test";
 
   meta = with stdenv.lib; {
     homepage = http://singularity.lbl.gov/;
