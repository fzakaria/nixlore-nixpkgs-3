From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] autobright-ctl: enable strict dependencies
Date: Thu, 24 Dec 2026 14:44:12 +0000
Message-ID: <606940.patch.34118b0bbf99@nixpkgs.nixlore.dev>
In-Reply-To: <606940@nixpkgs.nixlore.dev>
References: <606940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606940/commits/34118b0bbf99ec702c9ec5500ad787c453483375
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-astra)
---
 pkgs/by-name/au/autobright-ctl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/autobright-ctl/package.nix b/pkgs/by-name/au/autobright-ctl/package.nix
index c0b9bffce3aa..d9776be48a7a 100644
--- a/pkgs/by-name/au/autobright-ctl/package.nix
+++ b/pkgs/by-name/au/autobright-ctl/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation {
     hash = "sha256-7gnHwiSD9NQhOU624L5qzL2ko20QOtPHrnCWpIQ7zEo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildPhase = ''
     runHook preBuild
     $CC -fobjc-arc -o autobright-ctl autobright-ctl.m -framework Foundation
