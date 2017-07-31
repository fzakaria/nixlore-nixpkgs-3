From: "Valentin Shirokov" <regellosigkeitsaxiom@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Removed deprecation warning for networking.extraHosts
Date: Mon, 31 Jul 2017 07:34:44 +0000
Message-ID: <27791.patch.cbb48dd3527c@nixpkgs.nixlore.dev>
In-Reply-To: <27791@nixpkgs.nixlore.dev>
References: <27791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27791/commits/cbb48dd3527c19ee81de78d58386b5ab4c8c68cc
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 055e45e4a51a..3a643943d3d4 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -199,9 +199,6 @@ in
 
   config = {
 
-    warnings = optional (cfg.extraHosts != "")
-      "networking.extraHosts is deprecated, please use networking.hosts instead";
-
     environment.etc =
       { # /etc/services: TCP/UDP port assignments.
         "services".source = pkgs.iana-etc + "/etc/services";
