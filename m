From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] tikzit: get rid of now-superfluous preBuild hook
Date: Mon, 15 Oct 2018 18:50:01 +0000
Message-ID: <48479.patch.8b635ab2e8a3@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/8b635ab2e8a3de8beaea609b08ccf12c87ad20cd
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index 47bb976dc65d..34c40acbd590 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -7,17 +7,13 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "tikzit";
     repo = "tikzit";
-    rev = "24fbb3b7aca8dd5b957397a046d3cb71a00b324c";
-    sha256 = "03wycizv1d42zrb8irj2zqkqhdsvwkjcwxympqqcg11apicqv252";
+    rev = "fcc77f8b47882a77a9fced1e131fc6db092db749";
+    sha256 = "0xlk7k464s0f06bnkdj7jzdrhmxxsr0304zi7rgl6x5mgs022jk1";
   };
 
   nativeBuildInputs = [ qmake qttools flex bison ];
   buildInputs = [ qtbase ];
 
-  preBuild = ''
-    PREFIX=$out qmake
-  '';
-
   meta = with stdenv.lib; {
     description = "A graphical tool for rapidly creating graphs and diagrams using PGF/TikZ";
     longDescription = ''
