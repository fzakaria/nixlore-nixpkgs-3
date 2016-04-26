From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] More base packages that we already had in Gentoo.
Date: Tue, 26 Apr 2016 09:01:37 +0000
Message-ID: <14995.patch.08ec09e81a75@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/08ec09e81a75baa7a0542553d630963067831580
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20505
---
 .../modules/flyingcircus/platform/default.nix | 35 +++++++++++++++++--
 pkgs/tools/networking/nc6/default.nix         |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 55d24aafeea8..0ac82be547a0 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -152,33 +152,64 @@ in
 
     sound.enable = false;
     fonts.fontconfig.enable = true;
-
     environment.systemPackages = with pkgs; [
+        aespipe
+        apacheHttpd
         atop
+        bc
         bind
+        bundler
+        curl
         cyrus_sasl
         db
         dstat
         fcagent
+        fio
         gcc
+        gdbm
         git
+        gnupg
+        go
+        graphviz
+        imagemagick
+        inetutils
+        iotop
+        kerberos
+        libmemcached
         libxml2
         libxslt
+        links
+        lsof
+        lynx
         mercurial
+        mmv
+        nano
+        nc6
         ncdu
+        netcat
+        ngrep
         nmap
+        nodejs
         openldap
         openssl
+        php
+        postgresql
+        protobuf
         psmisc
         pv
         python27Full
         python27Packages.virtualenv
         python3
-        utillinuxCurses
         screen
+        strace
+        subversion
         sysstat
         tcpdump
+        telnet
+        traceroute
         tree
+        unzip
+        utillinuxCurses
         vim
         zlib
     ];
diff --git a/pkgs/tools/networking/nc6/default.nix b/pkgs/tools/networking/nc6/default.nix
index 9c0979294715..bc46552b2021 100644
--- a/pkgs/tools/networking/nc6/default.nix
+++ b/pkgs/tools/networking/nc6/default.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation {
     urls = [
       ftp://ftp.deepspace6.net/pub/ds6/sources/nc6/nc6-1.0.tar.bz2
       http://fossies.org/linux/privat/nc6-1.0.tar.bz2
+      http://pkgs.fedoraproject.org/repo/pkgs/nc6/nc6-1.0.tar.bz2/5074bc51989420a1f68716f93322030f/nc6-1.0.tar.bz2
     ];
     sha256 = "01l28zv1yal58ilfnz6albdzqqxzsx3a58vmc14r9gv0bahffdgb";
   };
