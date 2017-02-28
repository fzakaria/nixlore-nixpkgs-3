From: "Gauthier POGAM--LE MONTAGNER" <kendos.kenlen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] idea.idea-community: remove old version
Date: Tue, 28 Feb 2017 21:52:11 +0000
Message-ID: <23297.patch.a6a3be7eeb08@nixpkgs.nixlore.dev>
In-Reply-To: <23297@nixpkgs.nixlore.dev>
References: <23297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23297/commits/a6a3be7eeb08d00705f44a5a6f4acb17e071a5e3
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 9f8966c0499a..b7f6b07a5e05 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -146,18 +146,6 @@ in
     wmClass = "jetbrains-clion";
   };
 
-  idea14-community = buildIdea rec {
-    name = "idea-community-${version}";
-    version = "14.1.7";
-    description = "Integrated Development Environment (IDE) by Jetbrains, community edition";
-    license = stdenv.lib.licenses.asl20;
-    src = fetchurl {
-      url = "https://download.jetbrains.com/idea/ideaIC-${version}.tar.gz";
-      sha256 = "1i4mdjm9dd6zvxlpdgd3bqg45ir0cfc9hl55cdc0hg5qwbz683fz";
-    };
-    wmClass = "jetbrains-idea-ce";
-  };
-
   idea-community = buildIdea rec {
     name = "idea-community-${version}";
     version = "2016.3.4";
