From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] module sks: remove leftover service dependencies
Date: Thu, 20 Jul 2017 07:50:46 +0000
Message-ID: <27515.patch.0d5eeb935b2b@nixpkgs.nixlore.dev>
In-Reply-To: <27515@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515/commits/0d5eeb935b2b280ccee4e03213109fdf2fac86c2
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sks.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
index 711f6a6796a6..62308428f326 100644
--- a/nixos/modules/services/security/sks.nix
+++ b/nixos/modules/services/security/sks.nix
@@ -63,8 +63,6 @@ in
       user = config.users.users.sks.name;
     in {
       sks-keyserver = {
-        wants = [ "sks-init.service" ];
-        after = [ "sks-init.service" ];
         wantedBy = [ "multi-user.target" ];
         preStart = ''
           mkdir -p ${home}/dump
