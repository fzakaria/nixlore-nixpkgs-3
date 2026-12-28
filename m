From: "Zoe Roux" <zoe.roux@zoriya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsstail-py: disable python metadata check
Date: Mon, 28 Dec 2026 08:26:39 +0000
Message-ID: <608386.patch.caf8430c9c60@nixpkgs.nixlore.dev>
In-Reply-To: <608386@nixpkgs.nixlore.dev>
References: <608386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608386/commits/caf8430c9c60b7f8ff68b9d88c8409ae50c9b2e8
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/rs/rsstail-py/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rs/rsstail-py/package.nix b/pkgs/by-name/rs/rsstail-py/package.nix
index 0a43daa490ef..0ccfd0fc1c13 100644
--- a/pkgs/by-name/rs/rsstail-py/package.nix
+++ b/pkgs/by-name/rs/rsstail-py/package.nix
@@ -8,6 +8,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "0.6.0";
   pyproject = true;
 
+  # Python project is called rsstail
+  dontCheckPythonMetadata = true;
+
   src = fetchPypi {
     pname = "rsstail";
     inherit (finalAttrs) version;
