From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] set home folder for building garden-runc
Date: Wed, 09 Jan 2019 07:45:35 +0000
Message-ID: <53691.patch.e25ee1a40b74@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/e25ee1a40b74abf2f155d7f19a4bbff7c27bd924
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/garden-runc/default.nix                       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
index 4b279a8635ae..d406e99f5633 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
@@ -38,12 +38,13 @@ let
       buildFlags = [ "-tags daemon" ];
       dontInstall = true;
 
-      preBuild = ''
+      buildPhase = ''
         LINUX_ASSETS=$PWD/linux
         mkdir -p $LINUX_ASSETS/bin
         mkdir -p $LINUX_ASSETS/sbin
         export GOPATH=$GOPATH:$PWD
 
+        export HOME=$PWD
         go install code.cloudfoundry.org/guardian/cmd/dadoo
         cp bin/dadoo "$LINUX_ASSETS/bin"
 
@@ -57,7 +58,8 @@ let
 
         go-bindata -nomemcopy -pkg bindata -o src/code.cloudfoundry.org/guardian/bindata/bindata.go linux/...
         go build -tags daemon -o $out/bin/gdn code.cloudfoundry.org/guardian/cmd/gdn
-
+      '';
+      installPhase = ''
         cp -r $LINUX_ASSETS/. $out/assets
       '';
     };
