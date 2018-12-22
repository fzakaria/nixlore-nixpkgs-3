From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] jre: use adoptopenjdk-jre-bin on aarch
Date: Sat, 22 Dec 2018 09:33:22 +0000
Message-ID: <52667.patch.fa3a0f4a58d3@nixpkgs.nixlore.dev>
In-Reply-To: <52667@nixpkgs.nixlore.dev>
References: <52667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52667/commits/fa3a0f4a58d3a203d97744fca0dada13c55c06fc
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2088ae10a312bd53cb6343e391dcf7368732c3af)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6629f702c7c3..750b26dbd043 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6914,7 +6914,7 @@ with pkgs;
           ((openjdk10.override { minimal = true; }).jre // { outputs = [ "jre" ]; }));
 
   jdk = jdk8;
-  jre = jre8;
+  jre = if stdenv.isAarch32 || stdenv.isAarch64 then adoptopenjdk-jre-bin else jre8;
   jre_headless = jre8_headless;
 
   inherit (callPackages ../development/compilers/graalvm { }) mx jvmci8 graalvm8;
