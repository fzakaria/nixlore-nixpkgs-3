From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] platformio: remove marshmallow override
Date: Fri, 25 Dec 2026 10:10:59 +0000
Message-ID: <607168.patch.085a0d222003@nixpkgs.nixlore.dev>
In-Reply-To: <607168@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168/commits/085a0d222003cf0adb420f7db7cdb42c356f5910
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225101059.AAuoKofu8PA7A0lUEh7LTGteRMtzd_oiuIIp0OEA4h8@z>

https://github.com/platformio/platformio-core/blob/41055c1c52cfe3f201561cbad69f1ac00f6005c3/pyproject.toml#L38

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pl/platformio-core/package.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index 1e6b0ef18495..fffccba8837e 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -14,24 +14,7 @@
 let
   python = python3.override {
     self = python;
-    packageOverrides = self: super: {
-      marshmallow = super.marshmallow.overridePythonAttrs (oldAttrs: rec {
-        version = "3.26.1";
-        src = fetchFromGitHub {
-          owner = "marshmallow-code";
-          repo = "marshmallow";
-          tag = version;
-          hash = "sha256-l5pEhv8D6jRlU24SlsGQEkXda/b7KUdP9mAqrZCbl38=";
-        };
-
-        dependencies = with python3.pkgs; [ packaging ];
-
-        disabledTests = [
-          # 'year must be in 1..9999, not 292278994' instead of 'out of range'
-          "test_from_timestamp_with_overflow_value"
-        ];
-      });
-    };
+    packageOverrides = self: super: { };
   };
   python3Packages = python.pkgs;
 in
