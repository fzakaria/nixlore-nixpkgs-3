From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] cc-wrapper: -pie is a ldflag
Date: Tue, 09 Feb 2016 15:47:30 +0000
Message-ID: <12895.patch.05a02c53a060@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/05a02c53a06043f6138a910adf073723a3f066d3
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening b/pkgs/build-support/cc-wrapper/add-hardening
index 08fdd52be08a..f211d11ab3ed 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening
+++ b/pkgs/build-support/cc-wrapper/add-hardening
@@ -15,7 +15,8 @@ if [[ ! $hardeningDisable == "all" ]]; then
           hardeningCFlags+=('-fstack-protector-strong')
           ;;
         pie)
-          hardeningCFlags+=('-fPIE' '-pie')
+          hardeningCFlags+=('-fPIE')
+          hardeningLDFlags+=('-pie')
           ;;
         pic)
           hardeningCFlags+=('-fPIC')
