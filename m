From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peergos: fix nix-update-script
Date: Tue, 29 Dec 2026 08:11:44 +0000
Message-ID: <608840.patch.c68e546e7ef2@nixpkgs.nixlore.dev>
In-Reply-To: <608840@nixpkgs.nixlore.dev>
References: <608840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608840/commits/c68e546e7ef2bce9b7eeae39dc46e715100790c9
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fda6c771efe6d43267a6a6e1568981ee3e748c49)
---
 pkgs/by-name/pe/peergos/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index be7324cc7ff5..27316453fbe6 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -83,7 +83,13 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Upstream tags pre-releases as well; only follow final releases
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
+  };
 
   meta = {
     changelog = "https://github.com/Peergos/web-ui/releases/tag/v${version}";
