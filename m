From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flow: 0.72.0 -> 0.75.0
Date: Tue, 03 Jul 2018 17:37:05 +0000
Message-ID: <42926.patch.f4e58cb88964@nixpkgs.nixlore.dev>
In-Reply-To: <42926@nixpkgs.nixlore.dev>
References: <42926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42926/commits/f4e58cb88964ba38f8fe64c44262a6c797c85e43
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/flow/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
index 7ba4bbf25d12..07f3053b9d43 100644
--- a/pkgs/development/tools/analysis/flow/default.nix
+++ b/pkgs/development/tools/analysis/flow/default.nix
@@ -4,16 +4,23 @@
 with lib;
 
 stdenv.mkDerivation rec {
-  version = "0.72.0";
+  version = "0.75.0";
   name = "flow-${version}";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "flow";
     rev = "v${version}";
-    sha256 = "1lfnl1crwkygzbv3l85n30dqsfz627xrnmn4z3zxh7lazir5h8b8";
+    sha256 = "0xrcjjk16w6anpy58qa4la1jyfjs0xg5xkp58slhai996wqif24k";
   };
 
+  # lwt.log is being split out into a separate package, so this can be
+  # removed once nixpkgs is updated.
+  # See https://github.com/ocsigen/lwt/issues/453#issuecomment-352897664
+  postPatch = ''
+    substituteInPlace Makefile --replace lwt_log lwt.log
+  '';
+
   installPhase = ''
     mkdir -p $out/bin
     cp bin/flow $out/bin/
