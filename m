From: "Bojan Nikolic" <b.nikolic@mrao.cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazaar: enable sftp transport
Date: Tue, 13 Dec 2016 22:16:01 +0000
Message-ID: <21132.patch.a98c803f57fe@nixpkgs.nixlore.dev>
In-Reply-To: <21132@nixpkgs.nixlore.dev>
References: <21132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21132/commits/a98c803f57fee39d1c9dd58073fc6af513f4809a
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SFTP transport needs python paramiko package, which is now an optional
input
---
 pkgs/applications/version-management/bazaar/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/bazaar/default.nix b/pkgs/applications/version-management/bazaar/default.nix
index a397acddbcfa..47d667a0c067 100644
--- a/pkgs/applications/version-management/bazaar/default.nix
+++ b/pkgs/applications/version-management/bazaar/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, python2Packages }:
+{ stdenv, fetchurl, python2Packages
+, withSFTP ? true
+ }:
 
 python2Packages.buildPythonApplication rec {
   version = "2.7";
@@ -12,6 +14,9 @@ python2Packages.buildPythonApplication rec {
 
   doCheck = false;
 
+  propagatedBuildInputs = []
+  ++ stdenv.lib.optionals withSFTP [ python2Packages.paramiko ];
+
   # Bazaar can't find the certificates alone
   patches = [ ./add_certificates.patch ];
   postPatch = ''
