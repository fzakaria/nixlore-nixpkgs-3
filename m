From: "eyjhbb@gmail.com" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-go: use npm module
Date: Mon, 16 Mar 2020 11:29:35 +0000
Message-ID: <82723.patch.5e1f664554cf@nixpkgs.nixlore.dev>
In-Reply-To: <82723@nixpkgs.nixlore.dev>
References: <82723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82723/commits/5e1f664554cf8c1238966644f3d3cb6c26f43f1b
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index e4710e27193c..e92dd8283466 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -124,6 +124,10 @@ self: super: {
       substituteInPlace "$out"/share/vim-plugins/coc-go/src/utils/tools.ts \
         --replace 'const cmd = `GOPATH=''${gopath}; go ''${args}`' 'const cmd = `GOPATH=''${gopath}; ${go}/bin/go ''${args}`'
     '';
+
+    pname = "coc-go";
+    version = nodePackages.coc-go.version;
+    src = "${nodePackages.coc-go}/lib/node_modules/coc-go";
   });
 
   coc-css = buildVimPluginFrom2Nix {
