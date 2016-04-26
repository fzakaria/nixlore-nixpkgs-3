From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] Shuffle kernel config around. We already had a place with settings.
Date: Tue, 26 Apr 2016 09:01:47 +0000
Message-ID: <14995.patch.f961621d941f@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/f961621d941f8629a803b16f5520d4ef9dcb3ed6
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/packages/default.nix | 11 -----------
 nixos/modules/flyingcircus/platform/default.nix |  5 ++++-
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/flyingcircus/packages/default.nix b/nixos/modules/flyingcircus/packages/default.nix
index def2578dac75..f4c5d53e3169 100644
--- a/nixos/modules/flyingcircus/packages/default.nix
+++ b/nixos/modules/flyingcircus/packages/default.nix
@@ -17,16 +17,5 @@
     sensu = pkgs.callPackage ./sensu { };
     uchiwa = pkgs.callPackage ./uchiwa { };
 
-    stdenv = pkgs.stdenv // {
-      platform = pkgs.stdenv.platform // {
-        kernelExtraConfig =
-        ''
-        DEBUG_INFO y
-        LATENCYTOP y
-        SCHEDSTATS y
-        '';
-      };
-    };
-
   };
 }
diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 5965566f5a20..20b4a6f38585 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -232,8 +232,11 @@ in
       { linux_4_3 = pkgs.linux_4_3.override {
           extraConfig =
             ''
-              IPV6_MULTIPLE_TABLES y
+              DEBUG_INFO y
               IP_MULTIPLE_TABLES y
+              IPV6_MULTIPLE_TABLES y
+              LATENCYTOP y
+              SCHEDSTATS y
             '';
         };
         nagiosPluginsOfficial = pkgs.nagiosPluginsOfficial.overrideDerivation (oldAttrs: {
