From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Discord's move from Electron to Rust (Discord Phoenix)
Date: Thu, 17 Dec 2026 10:25:46 +0000
Message-ID: <583381.c7802896552@nixpkgs.nixlore.dev>
In-Reply-To: <583381@nixpkgs.nixlore.dev>
References: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381#issuecomment-7802896552
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once Phoenix is the default, whether to move it to pkgs/by-name/di/discord (and alias discord-phoenix to it) or keep discord-phoenix and alias pkgs.discord to it

I don't see much sense in having two attributes that point to the same thing

> How to handle Electron only overrides (withVencord, withOpenASAR, withTTS, enableAutoscroll, etc.) when pkgs.discord switches over so existing configs fail with a clear message instead of a generic override error?

You could do something like this

```patch
diff --git a/pkgs/by-name/di/discord-phoenix/package.nix b/pkgs/by-name/di/discord-phoenix/package.nix
index cc47d771172b..1cc684e1c0f8 100644
--- a/pkgs/by-name/di/discord-phoenix/package.nix
+++ b/pkgs/by-name/di/discord-phoenix/package.nix
@@ -8,8 +8,13 @@
   # One argument per item. On Darwin this only affects the CLI wrapper
   commandLineArgs ? [ ],
   useFHSEnv ? true,
+  withOpenASAR ? false,
+  withVencord ? false,
+  withEquicord ? false,
+  withMoonlight ? false,
 }:
-
+assert lib.assertMsg (withOpenASAR || withVencord || withEquicord || withMoonlight)
+  "Since Discord rewrote their client in Rust, `withOpenASAR`, `withVencord`, `withEquicord` and `withMoonlight` are now unsupported and broken";
 let
   sources = lib.importJSON ./sources.json;
   inherit (stdenvNoCC.hostPlatform) system isDarwin;
```
