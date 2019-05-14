From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: Depend on curl.dev to provide `curl-config`.
Date: Tue, 14 May 2019 23:58:05 +0000
Message-ID: <61527.patch.4d12eaeb2cc3@nixpkgs.nixlore.dev>
In-Reply-To: <61527@nixpkgs.nixlore.dev>
References: <61527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61527/commits/4d12eaeb2cc3afaf2c39b9856643913f36686ca2
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsStatic`, where otherwise curl linker flags
would not be correctly determined.
---
 .../version-management/git-and-tools/git/default.nix       | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index c76b82ffe6d4..7e30d491e699 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -59,7 +59,12 @@ stdenv.mkDerivation {
         --subst-var-by gettext ${gettext}
   '';
 
-  nativeBuildInputs = [ gettext perlPackages.perl ]
+  nativeBuildInputs =
+    [
+      curl.dev # git uses the `curl-config` executable to determine flags
+      gettext
+      perlPackages.perl
+    ]
     ++ stdenv.lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
          docbook_xsl docbook_xml_dtd_45 libxslt ];
   buildInputs = [curl openssl zlib expat cpio makeWrapper libiconv]
