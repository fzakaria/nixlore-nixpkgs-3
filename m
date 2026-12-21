From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] luaPackages.lua-resty-openidc: 1.9.4-1 -> 1.9.5-1
Date: Mon, 21 Dec 2026 21:35:22 +0000
Message-ID: <605724.patch.f82a0f09e24b@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/f82a0f09e24be7ec3e5bd9957e7e6fa6db51201a
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 pkgs/development/lua-modules/overrides.nix          |  7 -------
 2 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 7c75dd2b52f9..f57a563bca3c 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -2547,17 +2547,17 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "lua-resty-openidc";
-      version = "1.9.4-1";
+      version = "1.9.5-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/lua-resty-openidc-1.9.4-1.rockspec";
-          sha256 = "0pdh8mcvl947phd39ys1n5c6kvq5nmdrxn4arrrlwq8zkgry4xnj";
+          url = "mirror://luarocks/lua-resty-openidc-1.9.5-1.rockspec";
+          sha256 = "1pas9p0xr5nz9m9zbqidaqc3ms4vv8any5r9c5x9avihql7jxqzm";
         }).outPath;
       src = fetchFromGitHub {
         owner = "zmartzone";
         repo = "lua-resty-openidc";
-        tag = "v1.9.4";
-        hash = "sha256-w7x+XhrTHVlfRnFF87KPRb9foCsrnKOPOH2RA+PfaMw=";
+        tag = "v1.9.5";
+        hash = "sha256-DERaV7WFmOBoUptxIMiGVmDcOg4BDMwRGoIq66hBpn0=";
       };
 
       disabled = luaOlder "5.1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 7b1b74de6a69..75f194753cd8 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -565,13 +565,6 @@ in
     };
   });
 
-  lua-resty-openidc = prev.lua-resty-openidc.overrideAttrs (old: {
-    postConfigure = (old.postConfigure or "") + ''
-      substituteInPlace "$rockspecFilename" \
-        --replace-fail 'lua-resty-session == 4.3.0-1' 'lua-resty-session >= 4.3.0, < 5.0'
-    '';
-  });
-
   lua-resty-session = prev.lua-resty-session.overrideAttrs (old: {
     postConfigure = (old.postConfigure or "") + ''
       substituteInPlace "$rockspecFilename" \
