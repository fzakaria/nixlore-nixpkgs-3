From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 29 Dec 2026 12:18:01 +0000
Message-ID: <531657.c8185206611@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8185206611
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/531657#pullrequestreview-6464208817:
> is mitm-proxy affecting other programs?

I was investigating some of the failures after moving every package to `fetchPnpmCache`, and found out `aurral` is failing in the check phase because of the proxy. Removing the proxy env vars makes the build succeed:
```diff
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index d58797e5fab3..c242e67042e7 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -107,8 +107,8 @@ stdenv.mkDerivation (finalAttrs: {
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
     # Test forks start background workers, so bound their concurrency as well.
     testWorkers=$((NIX_BUILD_CORES < 2 ? NIX_BUILD_CORES : 2))
-    pnpm test --maxWorkers="$testWorkers"
-    pnpm run test:integration --maxWorkers="$testWorkers"
+    http_proxy="" https_proxy="" pnpm test --maxWorkers="$testWorkers"
+    http_proxy="" https_proxy="" pnpm run test:integration --maxWorkers="$testWorkers"
     runHook postCheck
   '';
```
There are other packages failing, possibly for the same reason, but I haven't looked into them yet.

Can we add a toggle to the `mitm-cache`'s config hook that prevents it from exporting `http{,s}_proxy` and instead exports `MITM_CACHE_ADDRESS`? Or clear out these vars after the configure phase?
