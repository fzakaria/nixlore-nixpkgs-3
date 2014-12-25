From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Custom Lua Modules for AwesomeWM Broke
Date: Thu, 25 Dec 2014 00:46:40 +0000
Message-ID: <5462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5462
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My additional modules for my awesomeWM configuration (specifically [menugen](https://github.com/copycat-killer/awesome-copycats/tree/master/menugen) and  [tyrannical](https://github.com/Elv13/tyrannical)) stopped working after an upgrade, giving me `attempt to call global XXXX(nil value)`, where XXXX is usually `module` or `unpack`.

I keep these in `~/.config/awesome/{tyrannical,menugen}` and use them like `local tyrannical = require("tyrannical")`.

This fixes it for me:

``` diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 663fa14..1ee8df0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9136,6 +9136,7 @@ let
   };
   awesome-3-5 = callPackage ../applications/window-managers/awesome {
     cairo = cairo.override { xcbSupport = true; };
+    luaPackages = luaPackages.override { lua = lua5_2_compat; };
   };
   awesome = awesome-3-5;
```

I'm just wondering if this should be something overriden by users or it should be made the default. If not, feel free to close this, otherwise I can open a PR.

Or maybe there is a better way for me to fix this for my situation(other than using `awesome.override` in `configuration.nix`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5462
