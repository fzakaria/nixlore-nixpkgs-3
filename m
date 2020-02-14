From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/stevenblack: allowList is clearer than whitelist
Date: Fri, 14 Feb 2020 13:11:24 +0000
Message-ID: <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
In-Reply-To: <80113@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113/commits/03e9184b587d592e1b97ee1368baa497a6630998
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/StevenBlack-hosts.nix   | 6 +++---
 .../applications/networking/StevenBlack-hosts/default.nix | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
index 95fceab80b81..bbb8450b5c1d 100644
--- a/nixos/modules/services/networking/StevenBlack-hosts.nix
+++ b/nixos/modules/services/networking/StevenBlack-hosts.nix
@@ -8,7 +8,7 @@ with lib;
         Flags to passs while building the hosts file.
         Note that compress and skipstatichosts are passed by default.
         See also <link xlink:href="https://github.com/StevenBlack/hosts#command-line-options>here</link> for details.
-        Note that options that modify directly the hosts file or he global DNS cache will error out
+        Note that options that modify directly the hosts file or the global DNS cache will error out
         as the host file is first built in the standard nix sandbox.
       '';
       default = {};
@@ -18,7 +18,7 @@ with lib;
       );
 
     };
-    whitelist = mkOption {
+    allowList = mkOption {
       description = "List of hosts names to allow,one host per line.";
       default = "";
       example = ''
@@ -42,7 +42,7 @@ with lib;
 
       networking.hostFiles = let
         hosts = pkgs.StevenBlack-hosts.override {
-          inherit (cfg) flags whitelist;
+          inherit (cfg) flags allowList;
         };
       in [( "${hosts}/share/StevenBlack-hosts/hosts" )];
     };
diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
index b4449768a416..ec15e427a359 100644
--- a/pkgs/applications/networking/StevenBlack-hosts/default.nix
+++ b/pkgs/applications/networking/StevenBlack-hosts/default.nix
@@ -1,5 +1,5 @@
 { stdenvNoCC, fetchFromGitHub, python3, lib
-, flags ? {} ,whitelist ? ""}:
+, flags ? {} ,allowList ? ""}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "StevenBlack-hosts";
@@ -11,15 +11,15 @@ stdenvNoCC.mkDerivation rec {
     sha256 ="zQMzXci1/21PCvi8AGqyDataQl/kQJJ+jszxXd2XMQc=";
   };
 
-  inherit whitelist;
-  passAsFile = ["whitelist"];
+  inherit allowList;
+  passAsFile = ["allowList"];
   buildPhase =
     let
       py = python3.withPackages (ps: with ps;[
         lxml beautifulsoup4
       ]);
     in ''
-      ln -s $whitelistPath whitelist
+      ln -s $allowListPath whitelist
       ${py}/bin/python updateHostsFile.py \
         ${lib.cli.toGNUCommandLineShell
           {} (flags // {
