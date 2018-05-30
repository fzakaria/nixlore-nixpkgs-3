From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] addressing reviews
Date: Wed, 30 May 2018 15:05:32 +0000
Message-ID: <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261/commits/612551e1746e6f40a50724da1a141aa9e9c13362
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mininet.nix            | 5 ++---
 pkgs/tools/virtualization/mininet/default.nix | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/mininet.nix b/nixos/modules/programs/mininet.nix
index bce142038873..ecc924325e6b 100644
--- a/nixos/modules/programs/mininet.nix
+++ b/nixos/modules/programs/mininet.nix
@@ -20,12 +20,11 @@ let
         $out/bin/mnexec \
         --prefix PATH : "${generatedPath}"
 
-      makeWrapper ${pyEnv}/bin/mn $out/bin/mn
+      ln -s ${pyEnv}/bin/mn $out/bin/mn
 
       # mn errors out without a telnet binary
       # pkgs.telnet brings an undesired ifconfig into PATH see #43105
-      # so we wrap it here instead
-      makeWrapper ${pkgs.telnet}/bin/telnet $out/bin/telnet
+      ln -s ${pkgs.telnet}/bin/telnet $out/bin/telnet
     '';
 in
 {
diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
index 1d6c5e1b1165..a2f4b1650876 100644
--- a/pkgs/tools/virtualization/mininet/default.nix
+++ b/pkgs/tools/virtualization/mininet/default.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
   buildFlags = [ "mnexec" ];
   makeFlags = [ "PREFIX=$(out)" ];
 
+  pythonPath = [ python.pkgs.setuptools ];
+  buildInputs = [ python which help2man ];
+
   installTargets = [ "install-mnexec" "install-manpages" ];
 
   preInstall = ''
@@ -33,7 +36,6 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  buildInputs = [ python.pkgs.wrapPython which help2man pyEnv ];
 
   meta = with lib; {
     description = "Emulator for rapid prototyping of Software Defined Networks";
