From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] add back preBuild hook
Date: Wed, 09 Jan 2019 07:45:20 +0000
Message-ID: <53691.patch.04b26cf6dda3@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/04b26cf6dda3eeefc5af463c38ec80e9739292e2
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/concourse/default.nix        | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index e2ad141f8652..d04df9849085 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -37,9 +37,7 @@ let
       subPackages = packages;
       goDeps = ./deps.nix;
       nativeBuildInputs = [ go-packr ];
-      inherit src;
-
-      inherit passthru;
+      inherit src passthru preBuild;
 
       # TODO: Get Worker version
       #-X github.com/concourse/atc/atccmd.WorkerVersion=${worker_version}
