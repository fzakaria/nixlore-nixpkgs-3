From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku{,with-server}: use `pyprojectVersionPatchHook` instead of disabling `pythonMetadataCheckHook` completely
Date: Wed, 30 Dec 2026 01:49:36 +0000
Message-ID: <609238.patch.2ab7d76b91f1@nixpkgs.nixlore.dev>
In-Reply-To: <609238@nixpkgs.nixlore.dev>
References: <609238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609238/commits/2ab7d76b91f1b686f83f0fa59cf15674c905f605
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
index 3ce882204614..1d1c6acddc88 100644
--- a/pkgs/by-name/bu/buku/package.nix
+++ b/pkgs/by-name/bu/buku/package.nix
@@ -37,11 +37,11 @@ buildPythonApplication (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    # 5.1.1 has version in dist-info as 5.1
+    pyprojectVersionPatchHook
     setuptools
   ];
 
-  # 5.1.1 has version in dist-info as 5.1
-  dontCheckPythonMetadata = true;
   disabledTests = [
     # As of 5.1.1 this test is incompatible with flask-admin >=2.1
     "test_create_redirect"
