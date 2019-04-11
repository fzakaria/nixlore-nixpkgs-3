From: "sveitser" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] move pytest to buildInputs
Date: Thu, 11 Apr 2019 03:00:44 +0000
Message-ID: <59295.patch.632271c1b87a@nixpkgs.nixlore.dev>
In-Reply-To: <59295@nixpkgs.nixlore.dev>
References: <59295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59295/commits/632271c1b87abab0c0bb87c0c9d2ed78b83fea30
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-watch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index 02a895685c3b..d968cf4cb6ee 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -17,7 +17,8 @@ buildPythonPackage rec {
     sha256 = "1fflnd3varpqy8yzcs451n8h7wmjyx1408qdin5p2qdksl1ny4q6";
   };
 
-  propagatedBuildInputs = [ colorama docopt watchdog pytest ];
+  buildInputs = [ pytest ];
+  propagatedBuildInputs = [ colorama docopt watchdog ];
 
   meta = with lib; {
     description = "A zero-config CLI tool that runs pytest on file change";
