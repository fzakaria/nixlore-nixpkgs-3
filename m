From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remote-exec: fix pythonMetadataCheckHook failure
Date: Sun, 27 Dec 2026 13:04:45 +0000
Message-ID: <608038.patch.69604c3127fd@nixpkgs.nixlore.dev>
In-Reply-To: <608038@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038/commits/69604c3127fdc10660e62e857416d085251557a2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remote-exec/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/re/remote-exec/package.nix b/pkgs/by-name/re/remote-exec/package.nix
index ed738f85dd7b..1697906e75b6 100644
--- a/pkgs/by-name/re/remote-exec/package.nix
+++ b/pkgs/by-name/re/remote-exec/package.nix
@@ -58,6 +58,14 @@ python3Packages.buildPythonApplication rec {
     "test/test_file_changes.py"
   ];
 
+  # fix pythonMetadataCheckHook failure
+  # https://github.com/remote-cli/remote/issues/56
+  # https://pypi.org/project/remote-exec/
+  # https://pypi.org/project/remote-exec-api/
+  preInstallCheck = ''
+    pname="remote-exec-api"
+  '';
+
   meta = {
     description = "Work with remote hosts seamlessly via rsync and ssh";
     homepage = "https://github.com/remote-cli/remote";
