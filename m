From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixos/dbus: use libxml2.bin for config check
Date: Thu, 24 Dec 2026 09:06:51 +0000
Message-ID: <606823.patch.52ad4c1222c4@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/52ad4c1222c462a4357b53d3510eac8db9dd37e0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090651.grYfmPwIHI9FnAt5Q7yo4koWbn5UgM0fWKZzE243BxY@z>

follow up from 925ad3e059abe828174f0bd12c0c90580dc18904

match the nixosTests.installer deps,
the tests don't have network access so packages need to be included in the vm
---
 nixos/modules/services/system/dbus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index d46f08a2f94f..234c750c1a13 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -164,7 +164,7 @@ in
           {
             inherit (cfg) packages;
             inherit configDir;
-            nativeBuildInputs = [ pkgs.libxml2 ];
+            nativeBuildInputs = [ pkgs.libxml2.bin ];
           }
           ''
             shopt -s nullglob
