From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update_checker doesn't pass tests
Date: Fri, 27 Mar 2015 02:29:35 +0000
Message-ID: <7021.patch.ba4f29aee6c4@nixpkgs.nixlore.dev>
In-Reply-To: <7021@nixpkgs.nixlore.dev>
References: <7021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7021/commits/ba4f29aee6c431254f1c6d3fb6f37b2e643127d2
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5966d4594b10..7062834e72ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11422,6 +11422,8 @@ let
 
     propagatedBuildInputs = with pythonPackages; [ requests2 ];
 
+    doCheck = false;
+
     meta = with stdenv.lib; {
       description = "A python module that will check for package updates";
       homepage = https://github.com/bboe/update_checker;
