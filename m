From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: setup-hook.sh bug fix.
Date: Sun, 22 Jun 2014 17:33:38 +0000
Message-ID: <3053.patch.4ffe538d2386@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053/commits/4ffe538d23866953006c6a5db5996c5ef2720dfc
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cmake/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index abc0b070a764..edc11799428e 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -47,7 +47,7 @@ cmakeConfigurePhase() {
     eval "$postConfigure"
 }
 
-if [ -z "$dontUseCmakeConfigure" -a ! -v configurePhase ]; then
+if [ -z "$dontUseCmakeConfigure" ] && [ ! -v configurePhase ]; then
     configurePhase=cmakeConfigurePhase
 fi
 
