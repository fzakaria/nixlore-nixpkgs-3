From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pelican-wings: 1.0.0-rc.4 -> 1.0.0
Date: Fri, 11 Dec 2026 10:11:40 +0000
Message-ID: <600723.patch.9568914e29b6@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723/commits/9568914e29b609c5cabc83259a6626721423e3fc
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211101140.4wQ1Zx1MB0UeB7XguUlFvhpVuM9laIABHTxbDoqOQyQ@z>

---
 pkgs/by-name/pe/pelican-wings/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
index 20ab5cf962f0..38c118765a80 100644
--- a/pkgs/by-name/pe/pelican-wings/package.nix
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -4,17 +4,16 @@
   fetchFromGitHub,
   testers,
   runCommand,
-  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "pelican-wings";
-  version = "1.0.0-rc.4";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "wings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oyBzRi//ljWRMhMpjDr569yTR2XJqtIxoLFCCTvu0Y8=";
+    hash = "sha256-jKaeOOVPFRfEAczSiHp/Klqk3rBWp6joxT84n5i36xc=";
   };
 
   vendorHash = "sha256-DqXKoi8uw5dbpK7tsu2qWq/kFG09SMX0HYhlE5JZng8=";
@@ -42,10 +41,6 @@ buildGoModule (finalAttrs: {
         touch $out
       '';
     };
-
-    updateScript = nix-update-script {
-      extraArgs = [ "--version=unstable" ];
-    };
   };
 
   # Skip checks that try to set setuid, setgid, sticky, which are blocked by the nix sandbox.
