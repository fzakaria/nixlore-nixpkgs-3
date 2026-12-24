From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint.plugins.*: do not check Python metadata
Date: Thu, 24 Dec 2026 16:26:17 +0000
Message-ID: <606970.patch.88d61d64d57e@nixpkgs.nixlore.dev>
In-Reply-To: <606970@nixpkgs.nixlore.dev>
References: <606970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606970/commits/88d61d64d57e7b8acd329921391fc24231a99979
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it uses a custom buildPlugin function and prepends
octoprint-plugin-". This cannot match the Python
metadata for obvious reasons

Signed-off-by: Florian <florian.brandes@posteo.de>
---
 pkgs/by-name/oc/octoprint/plugins.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 26ea89d5c134..ee605a30574f 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -19,6 +19,8 @@ let
         propagatedBuildInputs = (args.propagatedBuildInputs or [ ]) ++ [ super.octoprint ];
         # none of the following have tests
         doCheck = false;
+        # pname "octoprint-plugin-xxx" cannot match Python metadata
+        dontCheckPythonMetadata = true;
       }
     );
 in
