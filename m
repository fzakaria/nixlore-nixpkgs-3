From: "Eric Bailey" <eric@ericb.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] noweb: remove noweb_awk
Date: Thu, 10 Jan 2019 06:39:11 +0000
Message-ID: <53734.patch.6db22bca4b39@nixpkgs.nixlore.dev>
In-Reply-To: <53734@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734/commits/6db22bca4b39fe9a95e7afc3a0c1078c01eb1257
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee3fc2477eed..6b65d2441b96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9684,9 +9684,9 @@ in
     gconf = pkgs.gnome2.GConf;
   };
 
-  noweb = noweb_icon;
-  noweb_awk = noweb_icon.override { icon-lang = null; };
-  noweb_icon = callPackage ../development/tools/literate-programming/noweb { };
+  # NOTE: Override and set icon-lang = null to use Awk instead of Icon.
+  noweb = callPackage ../development/tools/literate-programming/noweb { };
+
   nuweb = callPackage ../development/tools/literate-programming/nuweb { tex = texlive.combined.scheme-small; };
 
   nrfutil = callPackage ../development/tools/misc/nrfutil { };
