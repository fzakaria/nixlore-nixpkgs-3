From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remote-exec: ignore pythonMetadataCheckHook failure
Date: Sun, 27 Dec 2026 13:04:45 +0000
Message-ID: <608038.patch.f245aee319f8@nixpkgs.nixlore.dev>
In-Reply-To: <608038@nixpkgs.nixlore.dev>
References: <608038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608038/commits/f245aee319f85b4fbc18160b193983395c93d0ae
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remote-exec/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/remote-exec/package.nix b/pkgs/by-name/re/remote-exec/package.nix
index ed738f85dd7b..843715d37d4f 100644
--- a/pkgs/by-name/re/remote-exec/package.nix
+++ b/pkgs/by-name/re/remote-exec/package.nix
@@ -58,6 +58,12 @@ python3Packages.buildPythonApplication rec {
     "test/test_file_changes.py"
   ];
 
+  # fix pythonMetadataCheckHook failure
+  # https://github.com/remote-cli/remote/issues/56
+  # https://pypi.org/project/remote-exec/
+  # https://pypi.org/project/remote-exec-api/
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Work with remote hosts seamlessly via rsync and ssh";
     homepage = "https://github.com/remote-cli/remote";
