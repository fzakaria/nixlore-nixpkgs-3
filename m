From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] update
Date: Tue, 12 Feb 2019 11:21:51 +0000
Message-ID: <55635.patch.2234dc5b1457@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635/commits/2234dc5b145793554104ec2c8d93676c176b6e37
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/module.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
index 1c588f0005fa..70b6e08bc22e 100644
--- a/pkgs/applications/editors/neovim/module.nix
+++ b/pkgs/applications/editors/neovim/module.nix
@@ -135,7 +135,8 @@ in
 
     rubyEnv = mkOption {
       type = types.package;
-      readOnly = true;
+      # readOnly = true;
+      # merge = mergeEqualOption;
       description = ''
         Read-only Ruby environment.
       '';
@@ -203,7 +204,7 @@ in
     };
 
     extraPython3Packages = mkOption {
-      type = with types; either extraPython3PackageType (listOf package);
+      type = with types; extraPython3PackageType;
       default = (_: []);
       defaultText = "ps: []";
       example = literalExample "(ps: with ps; [ python-language-server ])";
@@ -230,8 +231,10 @@ in
       pluginPython3Packages = getDeps "python3Dependencies" (requiredPlugins config);
     in
       python3Packages.python.withPackages (ps:
-              [ ps.pynvim ]
-              ++ (config.extraPython3Packages ps)
+      # debug.traceValSeq
+      # debug.traceValSeq
+      [ ps.pynvim ]
+              ++  (config.extraPython3Packages ps)
               ++ (concatMap (f: f ps) pluginPython3Packages)
               );
 
