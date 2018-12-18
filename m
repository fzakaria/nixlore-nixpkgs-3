From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: value is null while a set was expected, at pkgs/top-level/default.nix:63:5 (when nixops deploy)
Date: Tue, 18 Dec 2018 11:44:08 +0000
Message-ID: <51858.c448193197@nixpkgs.nixlore.dev>
In-Reply-To: <51858@nixpkgs.nixlore.dev>
References: <51858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51858#issuecomment-448193197
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on `nixops deploy --show-trace`, pinpointed to issue to `config` being `null` in `pkgs/top-level/default.nix`:63, so set intersection fails.

I'm not sure what I'm doing, but replaced `config` with `(if config == null then {} else config)` and it got further.

```
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index dcd443a1c29..2f41b0a27ca 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -60,7 +60,7 @@ in let
   localSystem = lib.systems.elaborate (
     # Allow setting the platform in the config file. This take precedence over
     # the inferred platform, but not over an explicitly passed-in one.
-    builtins.intersectAttrs { platform = null; } config
+    builtins.intersectAttrs { platform = null; } (if config == null then {} else config)
     // args.localSystem);
```

You can checkout `nixpkgs-channel`'s `nixos-unstable` branch, apply the patch, and do `NIX_PATH=nixpkgs=/path/to/my/nixpkgs-channels nixops deploy`.
