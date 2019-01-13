From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] asciinema: move nose to checkInputs
Date: Sun, 13 Jan 2019 23:42:08 +0000
Message-ID: <53911.patch.bc8e15eec4a0@nixpkgs.nixlore.dev>
In-Reply-To: <53911@nixpkgs.nixlore.dev>
References: <53911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53911/commits/bc8e15eec4a022f455995d459e7f0c302622f2c1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/asciinema/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
index f3fe081eeae6..1915d0dc8422 100644
--- a/pkgs/tools/misc/asciinema/default.nix
+++ b/pkgs/tools/misc/asciinema/default.nix
@@ -4,7 +4,6 @@ python3Packages.buildPythonApplication rec {
   pname = "asciinema";
   version = "2.0.2";
 
-  buildInputs = with python3Packages; [ nose ];
   propagatedBuildInputs = with python3Packages; [ requests ];
 
   src = fetchFromGitHub {
@@ -14,7 +13,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "1a2pysxnp6icyd08mgf66xr6f6j0irnfxdpf3fmzcz31ix7l9kc4";
   };
 
-  checkInputs = [ glibcLocales ];
+  checkInputs = [ glibcLocales python3Packages.nose ];
 
   checkPhase = ''
     LC_ALL=en_US.UTF-8 nosetests
