From: "AmineChikhaoui" <amine.chikhaoui91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] introduce a patches file in <pkg>/nix-support/
Date: Thu, 23 May 2019 21:13:42 +0000
Message-ID: <61974.patch.173f75da6c09@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974/commits/173f75da6c09fea81afd76eeae77690495169b2a
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be useful if we want to scan store paths in order to make
sure that e.g a security patch is applied.
A possible usage of this file would be to have Vulnix scan store paths
instead of derivations to generate a report.
---
 pkgs/stdenv/generic/setup.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index dcccdaa50ae5..7091fc2f701c 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1158,6 +1158,10 @@ fixupPhase() {
         printWords ${!propagatedInputsSlice} > "${!outputDev}/nix-support/$propagatedInputsFile"
     done
 
+    if [ -n "${patches:-}" ];then
+        mkdir -p "${!outputDev}/nix-support"
+        printWords $patches > "${!outputDev}/nix-support/patches"
+    fi
 
     if [ -n "${setupHook:-}" ]; then
         mkdir -p "${!outputDev}/nix-support"
