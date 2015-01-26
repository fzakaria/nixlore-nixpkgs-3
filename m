From: "Longrin Wischnewski" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: fix evaluation
Date: Mon, 26 Jan 2015 06:22:27 +0000
Message-ID: <5979.patch.ed4b0cd977fe@nixpkgs.nixlore.dev>
In-Reply-To: <5979@nixpkgs.nixlore.dev>
References: <5979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5979/commits/ed4b0cd977feb8e4e47bb9c01024c1300622af88
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 78497babb342..ddb0bd671dd1 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -10,7 +10,7 @@ let
   ruby = pkgs.gitlab.ruby;
   bundler = pkgs.bundler;
 
-  gemHome = "${pkgs.gitlab.env}/${ruby.gemPath}"
+  gemHome = "${pkgs.gitlab.env}/${ruby.gemPath}";
 
   databaseYml = ''
     production:
