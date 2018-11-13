From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: add ctest support to setup hook
Date: Tue, 13 Nov 2018 19:07:03 +0000
Message-ID: <50323.patch.3b7a51bf178f@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323/commits/3b7a51bf178f431596da3136f0e89f09e39abd13
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/cmake/setup-hook.sh         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index d37e25943b5f..11828662849e 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -91,6 +91,18 @@ if [ -z "$dontUseCmakeConfigure" -a -z "$configurePhase" ]; then
     configurePhase=cmakeConfigurePhase
 fi
 
+cmakeCheckPhase() {
+    runHook preCheck
+
+    ctest --extra-verbose
+
+    runHook postCheck
+}
+
+if [ -z "$dontUseCtest" -a -z "$checkPhase" ]; then
+    checkPhase=cmakeCheckPhase
+fi
+
 addEnvHooks "$targetOffset" addCMakeParams
 
 makeCmakeFindLibs(){
