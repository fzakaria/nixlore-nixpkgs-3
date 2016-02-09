From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] cc-wrapper: Disable pie when linking shared libraries
Date: Tue, 09 Feb 2016 15:47:36 +0000
Message-ID: <12895.patch.63f60b6a1398@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/63f60b6a13985645a821a9674ce23799d272eb16
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening b/pkgs/build-support/cc-wrapper/add-hardening
index f211d11ab3ed..ba6fd4f77a95 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening
+++ b/pkgs/build-support/cc-wrapper/add-hardening
@@ -16,7 +16,9 @@ if [[ ! $hardeningDisable == "all" ]]; then
           ;;
         pie)
           hardeningCFlags+=('-fPIE')
-          hardeningLDFlags+=('-pie')
+          if [[ ! "$*" =~ "-shared" ]]; then
+            hardeningLDFlags+=('-pie')
+          fi
           ;;
         pic)
           hardeningCFlags+=('-fPIC')
