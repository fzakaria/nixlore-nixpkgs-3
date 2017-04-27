From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib platform parsing: Turn assertion back on
Date: Thu, 27 Apr 2017 17:45:13 +0000
Message-ID: <25275.patch.7d546d777109@nixpkgs.nixlore.dev>
In-Reply-To: <25275@nixpkgs.nixlore.dev>
References: <25275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25275/commits/7d546d777109a448bb3bd80b67923326586fef31
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 26744322e9e4..39e2177ae730 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -9,7 +9,7 @@ let
   lib = import ../default.nix;
   setTypesAssert = type: pred:
     mapAttrs (name: value:
-      #assert pred value;
+      assert pred value;
       setType type ({ inherit name; } // value));
   setTypes = type: setTypesAssert type (_: true);
 
