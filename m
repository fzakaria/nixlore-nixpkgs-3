From: "Lucie" <lucie.daeye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pipenv: remove uncessary dependencies
Date: Sun, 14 Oct 2018 13:09:45 +0000
Message-ID: <48403.patch.e5d66b59c46f@nixpkgs.nixlore.dev>
In-Reply-To: <48403@nixpkgs.nixlore.dev>
References: <48403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48403/commits/e5d66b59c46fa24d0b55b31f41c88274fa072892
X-GitHub-Login: patjouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 1d23f5426a55..d1a643a46eda 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -11,7 +11,7 @@ with python3Packages; buildPythonApplication rec {
 
     LC_ALL = "en_US.UTF-8";
 
-    propagatedBuildInputs = [ pew pip requests flake8 parver invoke ];
+    propagatedBuildInputs = [ pew pip certifi ];
 
     doCheck = false;
 
