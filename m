From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udisks2: revive musl patching
Date: Mon, 25 Jun 2018 14:38:21 +0000
Message-ID: <42568.patch.d94d3b39b997@nixpkgs.nixlore.dev>
In-Reply-To: <42568@nixpkgs.nixlore.dev>
References: <42568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42568/commits/d94d3b39b997a7f83ab5757f919be8abe1e891ff
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we discussed this and believed this wasn't necessary,
but without it the build breaks w/musl so re-add it.
---
 pkgs/os-specific/linux/udisks/2-default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
index 6bb12c2c792a..0c0aa84a6bd3 100644
--- a/pkgs/os-specific/linux/udisks/2-default.nix
+++ b/pkgs/os-specific/linux/udisks/2-default.nix
@@ -42,6 +42,12 @@ in stdenv.mkDerivation rec {
     gtk-doc libxslt docbook_xml_dtd_412 docbook_xml_dtd_43 docbook_xsl
   ];
 
+  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
+      substituteInPlace udisks/udisksclient.c \
+        --replace 'defined( __GNUC_PREREQ)' 1 \
+        --replace '__GNUC_PREREQ(4,6)' 1
+  '';
+
   buildInputs = [
     expat libgudev libblockdev acl systemd glib libatasmart polkit
   ];
