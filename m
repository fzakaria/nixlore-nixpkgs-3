From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buku: set `dontCheckPythonMetadata`
Date: Mon, 28 Dec 2026 10:16:13 +0000
Message-ID: <608405.patch.4ca6009a1603@nixpkgs.nixlore.dev>
In-Reply-To: <608405@nixpkgs.nixlore.dev>
References: <608405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608405/commits/4ca6009a1603bf4e6e7e6913f0f6df84f7578742
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonMetadataCheckHook` related breakage, see #608011
---
 pkgs/by-name/bu/buku/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
index d94f4d6ca512..f1f42ca80a7d 100644
--- a/pkgs/by-name/bu/buku/package.nix
+++ b/pkgs/by-name/bu/buku/package.nix
@@ -40,6 +40,9 @@ buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  # 5.1.1 has version in dist-info as 5.1
+  dontCheckPythonMetadata = true;
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
