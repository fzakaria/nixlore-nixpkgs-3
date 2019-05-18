From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules: Ensure the colord user is a system user
Date: Sat, 18 May 2019 23:19:07 +0000
Message-ID: <61689.patch.f14cf438b418@nixpkgs.nixlore.dev>
In-Reply-To: <61689@nixpkgs.nixlore.dev>
References: <61689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61689/commits/f14cf438b4187ac2c13f2ff268bb573b93c08177
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, it should have an assigned uid and gid
---
 nixos/modules/services/x11/colord.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
index 17568df091d4..cf113ad2af8c 100644
--- a/nixos/modules/services/x11/colord.nix
+++ b/nixos/modules/services/x11/colord.nix
@@ -29,6 +29,7 @@ in {
     environment.etc."tmpfiles.d/colord.conf".source = "${pkgs.colord}/lib/tmpfiles.d/colord.conf";
 
     users.users.colord = {
+      isSystemUser = true;
       home = "/var/lib/colord";
       group = "colord";
     };
