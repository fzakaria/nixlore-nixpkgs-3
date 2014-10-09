From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] fixupPhase: Fix making the outputs writable
Date: Thu, 09 Oct 2014 13:58:10 +0000
Message-ID: <4438.patch.2db867eec9f0@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438/commits/2db867eec9f09648cae4c6e4ab8e4eae4cfc98f1
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index daba3b5db410..ebacb9952fcf 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -696,7 +696,7 @@ installPhase() {
 fixupPhase() {
     # Make sure everything is writable so "strip" et al. work.
     for output in $outputs; do
-        if [ -e "$output" ]; then chmod -R u+w "$output"; fi
+        if [ -e "${!output}" ]; then chmod -R u+w "${!output}"; fi
     done
 
     runHook preFixup
