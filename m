From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.MediaWikiAPI: init at 0.52
Date: Mon, 21 Dec 2026 10:41:22 +0000
Message-ID: <605428.patch.8837a9460fba@nixpkgs.nixlore.dev>
In-Reply-To: <605428@nixpkgs.nixlore.dev>
References: <605428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605428/commits/8837a9460fba0c6c4cae2fc39fd7bb21715bb82f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d6f9753fc33..cffbae1aa007 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21561,6 +21561,26 @@ with self;
     };
   };
 
+  MediaWikiAPI = buildPerlPackage {
+    pname = "MediaWiki-API";
+    version = "0.52";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/E/EX/EXOBUZZ/MediaWiki-API-0.52.tar.gz";
+      hash = "sha256-L1Cp2F6/bxK6yeCfUrz+rSz0GYAsFRkbFyck7i9J0MI=";
+    };
+    propagatedBuildInputs = [
+      JSON
+      LWP
+    ];
+    preCheck = "rm t/10-api.t"; # Edits a public test wiki when the network is reachable
+    meta = {
+      description = "Perl interface to the MediaWiki API";
+      homepage = "https://github.com/joolswills/mediawikiapi";
+      license = lib.licenses.gpl3Plus;
+      maintainers = with lib.maintainers; [ yiyu ];
+    };
+  };
+
   Memoize = buildPerlPackage {
     pname = "Memoize";
     version = "1.16";
