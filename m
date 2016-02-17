From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gettext: patch gettext references in gettext.sh
Date: Wed, 17 Feb 2016 14:42:11 +0000
Message-ID: <13072.patch.209ecd5cfdd0@nixpkgs.nixlore.dev>
In-Reply-To: <13072@nixpkgs.nixlore.dev>
References: <13072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13072/commits/209ecd5cfdd04e09901ba3ea37a8b4e6453d101a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash tools like `git rebase` use gettext.sh. But it doesn't find gettext
unless the user has installed it himself.
---
 pkgs/development/libraries/gettext/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 3d7cfc0ca310..1ef036aeac1a 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -47,6 +47,12 @@ stdenv.mkDerivation (rec {
     sed -i -e "s/\(am_libgettextlib_la_OBJECTS = \)error.lo/\\1/" gettext-tools/gnulib-lib/Makefile.in
   '';
 
+  postInstall = ''
+    substituteInPlace "$out/bin/gettext.sh" \
+      --replace "  gettext " "  $out/bin/gettext " \
+      --replace "  ngettext " "  $out/bin/ngettext "
+  '';
+
   buildInputs = [ xz ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
 
   enableParallelBuilding = true;
