From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] strings.nix: fix extraneous bit
Date: Sat, 03 Feb 2018 15:38:10 +0000
Message-ID: <34558.patch.ad7ff16b6e5c@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/ad7ff16b6e5c090b976bf941533dd2b74d1627f5
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 25fa69ce800a..81b486225f87 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -545,9 +545,11 @@ rec {
   getVersion = x:
    let
      parse = drv: (builtins.parseDrvName drv).version;
+    /** @cond EXCLUDE_THIS */
    in if isString x
       then parse x
       else x.version or (parse x.name);
+    /** @endcond */
 
   /**
   * @hideinitializer
