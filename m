From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.browserpass: Do not touch `nixpkgs.config`
Date: Sat, 10 Aug 2019 17:25:13 +0000
Message-ID: <66448.patch.ba1188682f2c@nixpkgs.nixlore.dev>
In-Reply-To: <66448@nixpkgs.nixlore.dev>
References: <66448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66448/commits/ba1188682f2c23f15a8231e9fb7a9fd597140674
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we set `nixpkgs.config.firefox` from within the script, it somehow
overrides settings that are done in a configuration.nix.
---
 nixos/modules/programs/browserpass.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/browserpass.nix b/nixos/modules/programs/browserpass.nix
index e1456d3c1848..fa21fceb4f52 100644
--- a/nixos/modules/programs/browserpass.nix
+++ b/nixos/modules/programs/browserpass.nix
@@ -27,6 +27,5 @@ with lib;
       "opt/brave/native-messaging-hosts/${appId}".source = source "hosts/chromium";
       "opt/brave/policies/managed/${appId}".source = source "policies/chromium";
     };
-    nixpkgs.config.firefox.enableBrowserpass = true;
   };
 }
