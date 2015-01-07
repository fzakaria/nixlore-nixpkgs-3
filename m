From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Put shell aliases in interactiveShellInit
Date: Wed, 07 Jan 2015 13:13:17 +0000
Message-ID: <5626.patch.5e6068d9136d@nixpkgs.nixlore.dev>
In-Reply-To: <5626@nixpkgs.nixlore.dev>
References: <5626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5626/commits/5e6068d9136d98b48180c064efb9e779202de68e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish/fish.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/programs/fish/fish.nix b/nixos/modules/programs/fish/fish.nix
index 1903b431aee6..7bbdd280a3bd 100644
--- a/nixos/modules/programs/fish/fish.nix
+++ b/nixos/modules/programs/fish/fish.nix
@@ -10,6 +10,10 @@ cfge = config.environment;
 
 cfg = config.programs.fish;
 
+fishAliases = concatStringsSep "\n" (
+  mapAttrsFlatten (k: v: "alias ${k}='${v}'") cfg.shellAliases
+);
+
 in
 
 {
@@ -87,6 +91,8 @@ in
         ${cfge.interactiveShellInit}
 
         ${cfg.promptInit}
+
+        ${fishAliases}
       '';
 
     };
