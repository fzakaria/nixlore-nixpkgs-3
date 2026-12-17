From: "Kelton Bassingthwaite" <keltonbassingthwaite@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.fennel: set meta.mainProgram
Date: Thu, 17 Dec 2026 21:17:42 +0000
Message-ID: <603934.patch.208cb3aecc6f@nixpkgs.nixlore.dev>
In-Reply-To: <603934@nixpkgs.nixlore.dev>
References: <603934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603934/commits/208cb3aecc6f71d642049a337bd629411af6c4a2
X-GitHub-Login: KGB33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `meta.mainProgram` to enable use with `lib.getExe`.
---
 pkgs/development/lua-modules/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index f4b07b833b95..7b1b74de6a69 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -203,6 +203,12 @@ in
     ];
   };
 
+  fennel = prev.fennel.overrideAttrs (old: {
+    meta = (old.meta or { }) // {
+      mainProgram = "fennel";
+    };
+  });
+
   fzf-lua = prev.fzf-lua.overrideAttrs {
     # FIXME: https://github.com/NixOS/nixpkgs/issues/431458
     # fzf-lua throws `address already in use` on darwin
