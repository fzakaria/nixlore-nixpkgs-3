From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] ocamlPackages.ppx_tools: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:46 +0000
Message-ID: <604836.patch.004891569ff6@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/004891569ff69f93cde780d973b44f74ebf791af
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225246.BK_n9NsFAwMh0wS927SNhgkA-tx5ps7bNBSLuZll3tI@z>

---
 pkgs/development/ocaml-modules/ppx_tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
index 863be71eceef..294790ba16ec 100644
--- a/pkgs/development/ocaml-modules/ppx_tools/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -86,6 +86,8 @@ else
 
     dontStrip = true;
 
+    __structuredAttrs = true;
+
     meta = meta // {
       inherit (ocaml.meta) platforms;
     };
