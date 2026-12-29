From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headroom: set dontCheckPythonMetadata = true
Date: Tue, 29 Dec 2026 17:25:35 +0000
Message-ID: <609028.patch.ecdbfc25b0fc@nixpkgs.nixlore.dev>
In-Reply-To: <609028@nixpkgs.nixlore.dev>
References: <609028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609028/commits/ecdbfc25b0fc217d87a1bfc437ea0240818b3641
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headroom/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index db8c972c34ff..9e73032b7a28 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -382,6 +382,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
       unzip -j "$dist"/*.whl 'headroom/_core.*' -d headroom
     '';
 
+  # The attribute and command are `headroom`, while upstream publishes the distribution as `headroom-ai`.
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Context optimization layer for LLM applications";
     homepage = "https://github.com/headroomlabs-ai/headroom";
