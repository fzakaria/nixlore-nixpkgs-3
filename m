From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] add fly to /opt/resource in concourse-pipeline resource
Date: Wed, 09 Jan 2019 07:45:32 +0000
Message-ID: <53691.patch.d3d69211cce7@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/d3d69211cce738802c04f926eb9ca62518956e94
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../assets/resources/concourse-pipeline-resource/default.nix   | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
index abdf22725c6e..82fe6fde1fcb 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
@@ -35,12 +35,11 @@ let
       bashInteractive
       cacert
       tzdata
-      fly
     ];
     postBuild = ''
       mkdir -p $out/opt/resource
       pushd $out
-        ln -st opt/resource/ ${concourse-pipeline-resource}/bin/*
+        ln -st opt/resource/ ${concourse-pipeline-resource}/bin/* ${fly}/bin/fly
       popd
     '';
   };
