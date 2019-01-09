From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] escape unit specifier
Date: Wed, 09 Jan 2019 07:45:33 +0000
Message-ID: <53691.patch.43841b3a9aae@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/43841b3a9aaef4de086da6140c874843ff9bd03a
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/continuous-integration/concourse/web.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
index a91d29fc1451..47de3a0d7f3e 100644
--- a/nixos/modules/services/continuous-integration/concourse/web.nix
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -219,7 +219,7 @@ in
         (!isNull cfg.postgres-password)
         [
           "--postgres-password"
-          (replaceChars ["$"] ["$$"] cfg.postgres-password)
+          (replaceChars ["$" "%"] ["$$" "%%"] cfg.postgres-password)
         ];
     args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs extraFlags]);
   in
