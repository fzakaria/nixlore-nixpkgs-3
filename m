From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/81] nixos docs: Use olinkdbs for the manual in manpages and manual
Date: Tue, 03 Sep 2019 17:43:07 +0000
Message-ID: <68020.patch.edd9da1032a8@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/edd9da1032a8b3440c65e3a6aa8a9bbb3e3f3a67
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/module.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/doc/module.nix b/nixos/doc/module.nix
index c58f200b11d7..ec378252de7c 100644
--- a/nixos/doc/module.nix
+++ b/nixos/doc/module.nix
@@ -47,6 +47,15 @@ in rec {
     generated-files = [
       generatedSources
     ];
+    olinks = {
+      # self-referential, as the generated options uses olinks. This
+      # is because the generated options also appear in man pages,
+      # and *that* doc set must use olinks.
+      #
+      # note: nix-doc-tools internally uses a passthru, so this isn't
+      #       actually an infinite loop.
+      manual = manual;
+    };
   };
 
   manualHTML = manual;
@@ -67,6 +76,9 @@ in rec {
     generated-files = [
       generatedSources
     ];
+    olinks = {
+      manual = manual;
+    };
   };
   manpagesShell = pkgs.nix-doc-tools {
     name = "nixos-man-pages";
