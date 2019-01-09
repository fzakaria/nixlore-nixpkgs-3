From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] fix garden-bin type
Date: Wed, 09 Jan 2019 07:45:23 +0000
Message-ID: <53691.patch.283634153a4c@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/283634153a4c0ec79ef7226e524560da043ce935
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/concourse/worker.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index af5b4759970f..4840f13e7b08 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -152,7 +152,7 @@ in
 
       garden-bin = mkOption {
         default = "${garden-runc}/bin/gdn";
-        type = with types; attrsOf str;
+        type = types.str;
         example = [ "/bin/gdn" ];
         description = ''
           Specifies the `gdn` executable location.
