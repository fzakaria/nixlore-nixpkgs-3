From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python notebook: use requests2 instead of requests
Date: Thu, 19 Nov 2015 14:06:34 +0000
Message-ID: <11151.patch.5c9c00b2b9a1@nixpkgs.nixlore.dev>
In-Reply-To: <11151@nixpkgs.nixlore.dev>
References: <11151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11151/commits/5c9c00b2b9a1a1e97605954e134057ae3c80e066
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22cdc99fcefc..356f5d0c59c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10328,7 +10328,7 @@ let
 
     buildInputs = with self; [nose]  ++ optionals isPy27 [mock];
 
-    propagatedBuildInputs = with self; [jinja2 tornado ipython_genutils traitlets jupyter_core jupyter_client nbformat nbconvert ipykernel terminado requests pexpect];
+    propagatedBuildInputs = with self; [jinja2 tornado ipython_genutils traitlets jupyter_core jupyter_client nbformat nbconvert ipykernel terminado requests2 pexpect];
 
     meta = {
       description = "The Jupyter HTML notebook is a web-based notebook environment for interactive computing";
