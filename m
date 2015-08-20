From: "Ian Duncan" <ian@iankduncan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use shared libsass for hsass
Date: Thu, 20 Aug 2015 02:54:05 +0000
Message-ID: <9360.patch.f70850fc2595@nixpkgs.nixlore.dev>
In-Reply-To: <9360@nixpkgs.nixlore.dev>
References: <9360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9360/commits/f70850fc2595b54f69cd6808b01a64afaf6277e2
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fde9bb782d8e..36271f54ce5b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -977,4 +977,12 @@ self: super: {
   # https://github.com/bos/configurator/issues/22
   configurator = dontCheck super.configurator;
 
+  # Use global libsass library in order to use hsass in the repl
+  hlibsass = overrideCabal super.hlibsass (drv: {
+    configureFlags = drv.configureFlags or [] ++ ["-fexternalLibsass"];
+    extraLibraries = drv.extraLibraries or [] ++ [ pkgs.libsass ];
+  });
+
+  # Use global libsass library in order to use hsass in the repl
+  hsass = hsass.overrideScope (self: super: { hlibsass = self.hlibsass; });
 }
