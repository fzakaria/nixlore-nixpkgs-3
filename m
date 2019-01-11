From: "AmineChikhaoui" <amine.chikhaoui91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allow extending PYTHONPATH for datadog-agent
Date: Fri, 11 Jan 2019 16:44:15 +0000
Message-ID: <53808.patch.c5530e0e81c3@nixpkgs.nixlore.dev>
In-Reply-To: <53808@nixpkgs.nixlore.dev>
References: <53808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53808/commits/c5530e0e81c3a86c31964c6ab510812d857cde69
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be useful to allow running datadog checks that import
different python libs.
---
 pkgs/tools/networking/dd-agent/6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dd-agent/6.nix b/pkgs/tools/networking/dd-agent/6.nix
index a4a3cc86f97b..ec490cce8a64 100644
--- a/pkgs/tools/networking/dd-agent/6.nix
+++ b/pkgs/tools/networking/dd-agent/6.nix
@@ -63,7 +63,7 @@ in buildGoPackage rec {
     cp -R $src/pkg/status/dist/templates $bin/share/datadog-agent
 
     wrapProgram "$bin/bin/agent" \
-      --set PYTHONPATH "$bin/${python.sitePackages}" \
+      --set PYTHONPATH "$bin/${python.sitePackages}:$PYTHONPATH" \
       --prefix LD_LIBRARY_PATH : ${systemd.lib}/lib
   '';
 
