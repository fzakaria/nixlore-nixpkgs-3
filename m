From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl: substitute /bin/pwd with host pwd
Date: Thu, 04 Apr 2019 17:44:14 +0000
Message-ID: <58979.patch.d14b124662eb@nixpkgs.nixlore.dev>
In-Reply-To: <58979@nixpkgs.nixlore.dev>
References: <58979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58979/commits/d14b124662ebdf2e572abea5c9abd48ed83fddc5
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 9adc72f941a2..d9fd23cc02f8 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, buildPackages
 , enableThreading ? stdenv ? glibc, makeWrapper
+, coreutils
 }:
 
 with lib;
@@ -55,9 +56,8 @@ let
       ++ optional crossCompiling ./MakeMaker-cross.patch;
 
     postPatch = ''
-      pwd="$(type -P pwd)"
       substituteInPlace dist/PathTools/Cwd.pm \
-        --replace "/bin/pwd" "$pwd"
+        --replace "/bin/pwd" "${coreutils}/bin/pwd"
     '' + stdenv.lib.optionalString crossCompiling ''
       substituteInPlace cnf/configure_tool.sh --replace "cc -E -P" "cc -E"
     '';
