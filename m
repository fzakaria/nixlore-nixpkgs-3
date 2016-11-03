From: "Michal Rus" <m@michalrus.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_airwave:_1.3.2_=E2=86=92_1.3.3?=
Date: Thu, 03 Nov 2016 13:11:17 +0000
Message-ID: <20126.patch.ce22a9c7baee@nixpkgs.nixlore.dev>
In-Reply-To: <20126@nixpkgs.nixlore.dev>
References: <20126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20126/commits/ce22a9c7baee91e11fe05e47f0c7d76f6a118d3b
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/airwave/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/airwave/default.nix b/pkgs/applications/audio/airwave/default.nix
index 95f86ad60ad7..39946fd5c7df 100644
--- a/pkgs/applications/audio/airwave/default.nix
+++ b/pkgs/applications/audio/airwave/default.nix
@@ -4,13 +4,13 @@
 
 let
 
-  version = "1.3.2";
+  version = "1.3.3";
 
   airwave-src = fetchFromGitHub {
     owner = "phantom-code";
     repo = "airwave";
     rev = version;
-    sha256 = "053kkx5yq1vas0qisidkgq0h6hzfwy3677jprjkcrwc4hp2i2v12";
+    sha256 = "1ban59skw422mak3cp57lj27hgq5d3a4f6y79ysjnamf8rpz9x4s";
   };
 
   stdenv_multi = overrideCC stdenv gcc_multi;
@@ -60,6 +60,9 @@ stdenv_multi.mkDerivation {
   # shrinking.
   dontPatchELF = true;
 
+  # Cf. https://github.com/phantom-code/airwave/issues/57
+  hardeningDisable = [ "format" ];
+
   cmakeFlags = "-DVSTSDK_PATH=${vst-sdk}";
 
   postInstall = ''
