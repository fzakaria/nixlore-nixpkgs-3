From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make stdenv build on Debian Squeeze
Date: Tue, 10 Dec 2013 16:32:09 +0000
Message-ID: <1354.patch.43415c4fe0ba@nixpkgs.nixlore.dev>
In-Reply-To: <1354@nixpkgs.nixlore.dev>
References: <1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1354/commits/43415c4fe0ba37ff1ad78bfb78ee2fcf81862601
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass SHELL=${stdenv.shell} to make in acl and attr.
This is needed, as both of those packages assume SHELL is bash-like,
and it's dash od Debian.
---
 pkgs/development/libraries/acl/default.nix  | 2 ++
 pkgs/development/libraries/attr/default.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index bc0821f39fdd..4eeac53e3bcd 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = "MAKE=make MSGFMT=msgfmt MSGMERGE=msgmerge XGETTEXT=xgettext ZIP=gzip ECHO=echo SED=sed AWK=gawk";
 
+  makeFlags = "SHELL=${stdenv.shell}";
+
   installTargets = "install install-lib install-dev";
 
   meta = {
diff --git a/pkgs/development/libraries/attr/default.nix b/pkgs/development/libraries/attr/default.nix
index 3c5855ea284f..b1730df0a709 100644
--- a/pkgs/development/libraries/attr/default.nix
+++ b/pkgs/development/libraries/attr/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = "MAKE=make MSGFMT=msgfmt MSGMERGE=msgmerge XGETTEXT=xgettext ECHO=echo SED=sed AWK=gawk";
 
+  makeFlags = "SHELL=${stdenv.shell}";
+
   installTargets = "install install-lib install-dev";
 
   meta = {
