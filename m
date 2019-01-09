From: "Ding Xiang Fei" <6884440+dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] use `fetchSubmodules` instead of `deepClone` (#2)
Date: Wed, 09 Jan 2019 07:45:11 +0000
Message-ID: <53691.patch.11f4538bf12e@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/11f4538bf12e440474c58792c88d06c6ed178885
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/concourse/garden-runc/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
index 5048134fc113..4a8dfae51518 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
@@ -18,8 +18,8 @@ let
   garden_src = fetchgit {
     rev = "v${version}";
     url = "https://github.com/cloudfoundry/garden-runc-release.git";
-    sha256 = "0470f3bxsqdy6npvpa87ga74s7h7955g9fdkb9g8gxh0mm6jxqqg";
-    deepClone = true;
+    sha256 = "1rk0k04r8mwabsj6pd63sc7653ahjbxs4bxmnihzsr5naihaxd4n";
+    fetchSubmodules = true;
   };
 
   nstar = callPackage ./nstar.nix { inherit garden_src; };
