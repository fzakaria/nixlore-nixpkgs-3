From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update ghidra.nix
Date: Wed, 27 Mar 2019 17:58:42 +0000
Message-ID: <58453.patch.dd34bf76e35e@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/dd34bf76e35e27aaa7e8e2aca352690132bd31b0
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/ghidra.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/ghidra.nix b/pkgs/tools/security/ghidra/ghidra.nix
index 1e0f75830f9f..b31ef9642779 100644
--- a/pkgs/tools/security/ghidra/ghidra.nix
+++ b/pkgs/tools/security/ghidra/ghidra.nix
@@ -37,8 +37,6 @@ in stdenv.mkDerivation {
 
   postFixup = ''
     mkdir -p "$out/bin"
-    #makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidraRun" \
-    #  --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
     ${lib.concatMapStrings jdkWrapper [
         "ghidraRun" "support/analyzeHeadless" "support/buildGhidraJar"
         "support/convertStorage" "support/dumpGhidraThreads" "support/ghidraDebug"
