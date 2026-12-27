From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nogon: 0.22.0 -> 0.23.0
Date: Sun, 27 Dec 2026 04:56:58 +0000
Message-ID: <607772.c8112345483@nixpkgs.nixlore.dev>
In-Reply-To: <607772@nixpkgs.nixlore.dev>
References: <607772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607772#issuecomment-8112345483
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607772](https://github.com/NixOS/nixpkgs/pull/607772)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057888047/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 25d73b383b49a3ed264d753964109005e90ccab7 → 25d73b383b49a3ed264d753964109005e90ccab7\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 25d73b383b49a3ed264d753964109005e90ccab7 --head 25d73b383b49a3ed264d753964109005e90ccab7 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/no/nogon/package.nix b/pkgs/by-name/no/nogon/package.nix
index 3529cd57c50b6bb9308e6f9e96b8240571bb9113..728e9428eb789ae4e5bf71f2dd98188728a55e25 100644
--- a/pkgs/by-name/no/nogon/package.nix
+++ b/pkgs/by-name/no/nogon/package.nix
@@ -13,18 +13,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nogon";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "nogon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tzaB2PmBtxJQlMy/4FV0ZwARmjmtu6VFa8j9pCAxS0s=";
+    hash = "sha256-UpqhGRtNfxVJqfgH1TxeAjNTanqi3drk6ZZdj3UI+Cw=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-BXs1VMZWxoLXvI2hDeiJoJIFwpz2xPCHg7NzegNrJ8o=";
+  vendorHash = "sha256-zzeV0qQAxNtJ2DHh+Oklk/SqhRRvOnzPmfZmm9/N8lM=";
   proxyVendor = true;
 
   nativeBuildInputs = [
@@ -64,7 +64,7 @@ buildGoModule (finalAttrs: {
 
       npmWorkspace = "webui/app";
       npmDepsFetcherVersion = 2;
-      npmDepsHash = "sha256-H15/vZbtJWqswRCLDPKcGJ2mvkek4Umo8V8G0dHaJW8=";
+      npmDepsHash = "sha256-DuAuHtx+qKPb3epzkq+MJMCoOqB6llXmEwW+8mCceEY=";
 
       # vite 8's rolldown pipeline does a dns.lookup('localhost') during `vite build`
       # which fails in darwin's relaxed sandbox without loopback access
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 2 packages
- `nogon.tests.nogon`
- `nogon`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `nogon.tests.nogon`
- `nogon`
