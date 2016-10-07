From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] phabricator module: add openssh to phd path
Date: Fri, 07 Oct 2016 08:53:45 +0000
Message-ID: <19319.patch.fb5ae810933f@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/fb5ae810933fa1394c10d6869557f84bf31e591c
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/phabricator.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/phabricator.nix b/nixos/modules/services/misc/phabricator.nix
index 70f5909638f6..214850006816 100644
--- a/nixos/modules/services/misc/phabricator.nix
+++ b/nixos/modules/services/misc/phabricator.nix
@@ -131,7 +131,7 @@ in {
         after = [ "network.target" "mysql.service" "phpfpm.service" ];
         wantedBy = [ "multi-user.target" ];
         path = with pkgs; [
-          php git
+          php git openssh
         ];
         script = ''
           ${pkgs.phabricator}/phabricator/bin/phd start
