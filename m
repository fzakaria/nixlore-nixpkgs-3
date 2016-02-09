From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] cc-wrapper: Disable pie for linking static libs
Date: Tue, 09 Feb 2016 15:47:37 +0000
Message-ID: <12895.patch.ab1092875a62@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/ab1092875a6292e6fc5fb34d48436cf02374e00c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening b/pkgs/build-support/cc-wrapper/add-hardening
index ba6fd4f77a95..92e10db3ea48 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening
+++ b/pkgs/build-support/cc-wrapper/add-hardening
@@ -16,7 +16,7 @@ if [[ ! $hardeningDisable == "all" ]]; then
           ;;
         pie)
           hardeningCFlags+=('-fPIE')
-          if [[ ! "$*" =~ "-shared" ]]; then
+          if [[ ! ("$*" =~ " -shared " || "$*" =~ " -static ") ]]; then
             hardeningLDFlags+=('-pie')
           fi
           ;;
