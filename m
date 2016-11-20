From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octoprint: allow any flask version
Date: Sun, 20 Nov 2016 22:18:50 +0000
Message-ID: <20590.patch.07950a24b6c3@nixpkgs.nixlore.dev>
In-Reply-To: <20590@nixpkgs.nixlore.dev>
References: <20590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20590/commits/07950a24b6c3e44976cb901b1e4493439d356462
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index fa0097272ffb..0488bb7e4b3e 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -69,6 +69,7 @@ in pythonPackages.buildPythonApplication rec {
       -e 's,Flask-Assets>=[^"]*,Flask-Assets,g' \
       -e 's,rsa>=[^"]*,rsa,g' \
       -e 's,PyYAML>=[^"]*,PyYAML,g' \
+      -e 's,flask>=[^"]*,flask,g' \
       setup.py
   '';
 
