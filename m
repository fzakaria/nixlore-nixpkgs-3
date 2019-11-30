From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] paperwork: wrap paperwork-shell
Date: Sat, 30 Nov 2019 11:59:48 +0000
Message-ID: <74732.patch.098a581fbcf3@nixpkgs.nixlore.dev>
In-Reply-To: <74732@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732/commits/098a581fbcf3ed1ef02574b9c01eb4f5a1fe539d
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperwork/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index 364ea8ba5251..4a51d0b20ccd 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -54,7 +54,8 @@ python3Packages.buildPythonApplication rec {
   }}/lib/aspell";
 
   postInstall = ''
-    ln -s ${python3Packages.paperwork-backend}/bin/paperwork-shell $out/bin
+    # paperwork-shell needs to be re-wrapped with access to paperwork
+    cp ${python3Packages.paperwork-backend}/bin/.paperwork-shell-wrapped $out/bin/paperwork-shell
   '';
 
   checkInputs = [ xvfb_run dbus.daemon ] ++ (with python3Packages; [ paperwork-backend ]);
