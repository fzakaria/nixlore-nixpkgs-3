From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/81] nixos: fixup manualHTMLIndex
Date: Tue, 03 Sep 2019 17:43:08 +0000
Message-ID: <68020.patch.62e64c1ce973@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/62e64c1ce9736f35cef6e3935e7891d2ac7cb7e0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/module.nix | 1 +
 nixos/release.nix    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/doc/module.nix b/nixos/doc/module.nix
index ec378252de7c..4a6cb7dafa1b 100644
--- a/nixos/doc/module.nix
+++ b/nixos/doc/module.nix
@@ -59,6 +59,7 @@ in rec {
   };
 
   manualHTML = manual;
+  manualHTMLIndex = "${manualHTML}/share/doc/nixos/index.html";
   manualHTMLShell = pkgs.nix-doc-tools {
     name = "nixos-manual";
     src = ./manual;
diff --git a/nixos/release.nix b/nixos/release.nix
index 4ac96d282f62..e7e65e08d5e8 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -131,6 +131,7 @@ in rec {
   manualHTMLShell = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTMLShell);
   doc-support = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualHTML.doc-support);
   manual = manualHTML; # TODO(@oxij): remove eventually
+
   manualEpub = (buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manualEpub));
   manpages = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manpages);
   manpagesShell = buildFromConfig ({ ... }: { }) (config: config.system.build.manual.manpagesShell);
