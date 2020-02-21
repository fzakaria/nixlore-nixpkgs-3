From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kitty: add debug symbols in separate output
Date: Fri, 21 Feb 2020 21:49:57 +0000
Message-ID: <80751.patch.df9814ba97f9@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751/commits/df9814ba97f96fb88738a0553a7a49c796f7aa95
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kitty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
index cdba8c3f686b..84dd5bac4045 100644
--- a/pkgs/applications/misc/kitty/default.nix
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -62,6 +62,7 @@ buildPythonApplication rec {
   propagatedBuildInputs = stdenv.lib.optional stdenv.isLinux libGL;
 
   outputs = [ "out" "terminfo" ];
+  separateDebugInfo = true;
 
   patches = [
     ./fix-paths.patch
