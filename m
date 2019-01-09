From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] version = 5.0.0
Date: Wed, 09 Jan 2019 07:45:34 +0000
Message-ID: <53691.patch.8a15ff3db47d@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/8a15ff3db47d6cec8380c8203f80a06d7de996b4
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/concourse/default.nix     | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index ac8c206c5ec5..2b398f2c3a3a 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -39,14 +39,9 @@ let
       nativeBuildInputs = [ go-packr ];
       inherit src passthru preBuild;
 
-      # TODO: Get Worker version
-      #-X github.com/concourse/atc/atccmd.WorkerVersion=${worker_version}
-      #-X main.WorkerVersion=${worker_version}
       buildFlagsArray = ''
         -ldflags=
-        -X github.com/concourse/concourse/fly/version.Version=${version}
-        -X main.Version=${version}
-        -X github.com/concourse/concourse/atc/atccmd.Version=${version}
+        -X github.com/concourse/concourse.Version=${version}
       '';
 
       meta = {
