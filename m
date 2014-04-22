From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] steam: fix extraBuildCommandsMulti on i686
Date: Tue, 22 Apr 2014 23:19:27 +0000
Message-ID: <2355.patch.dce9aaa440c5@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355/commits/dce9aaa440c5b12bf90d293383f19da2faaf2ff1
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-chrootenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-chrootenv/default.nix b/pkgs/build-support/build-fhs-chrootenv/default.nix
index b325c22a25a1..89dd2faf3ba4 100644
--- a/pkgs/build-support/build-fhs-chrootenv/default.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/default.nix
@@ -213,7 +213,7 @@ in stdenv.mkDerivation {
     cd "$out/sw"
     ${extraBuildCommands}
     cd "$out/sw"
-    ${extraBuildCommandsMulti}
+    ${if isMultiBuild then extraBuildCommandsMulti else ""}
     cd ..
   '';
 }
