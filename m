From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: fix build
Date: Sat, 26 Dec 2026 14:02:47 +0000
Message-ID: <607650.patch.8ce2e123397c@nixpkgs.nixlore.dev>
In-Reply-To: <607650@nixpkgs.nixlore.dev>
References: <607650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607650/commits/8ce2e123397cb5ca9d260b61f2f181cfab2c07ac
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's derived from 2.35, so reuse its packaging instead of _git, which
has moved on.
---
 pkgs/by-name/de/devenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index a95f36213a29..c097cb696da1 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -53,7 +53,7 @@ let
     ];
   };
 
-  nix_components = (nixVersions.nixComponents_git.overrideSource devenvNixSrc).overrideScope (
+  nix_components = (nixVersions.nixComponents_2_35.overrideSource devenvNixSrc).overrideScope (
     finalScope: prevScope: {
       version = devenvNixVersion;
     }
