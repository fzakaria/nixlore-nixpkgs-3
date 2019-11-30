From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] paperwork: also install paperwork-shell
Date: Sat, 30 Nov 2019 11:59:44 +0000
Message-ID: <74732.patch.d48bbf02d753@nixpkgs.nixlore.dev>
In-Reply-To: <74732@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732/commits/d48bbf02d753ee6e2b9b36a27fc41590c8c4b360
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is handy for bulk imports of documents, and does not increase the
closure size
---
 pkgs/applications/office/paperwork/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index 060389d08c35..364ea8ba5251 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -53,6 +53,10 @@ python3Packages.buildPythonApplication rec {
     paths = lib.collect lib.isDerivation aspellDicts;
   }}/lib/aspell";
 
+  postInstall = ''
+    ln -s ${python3Packages.paperwork-backend}/bin/paperwork-shell $out/bin
+  '';
+
   checkInputs = [ xvfb_run dbus.daemon ] ++ (with python3Packages; [ paperwork-backend ]);
   buildInputs = [
     gnome3.adwaita-icon-theme
