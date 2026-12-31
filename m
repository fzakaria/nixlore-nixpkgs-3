From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] gogup: 1.11.0 -> 1.12.3
Date: Thu, 31 Dec 2026 11:25:16 +0000
Message-ID: <609781.c8252625506@nixpkgs.nixlore.dev>
In-Reply-To: <609781@nixpkgs.nixlore.dev>
References: <609781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609781#issuecomment-8252625506
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609781](https://github.com/NixOS/nixpkgs/pull/609781)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52954444465/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 7706dbc4e987f17b37351d01440bb88560430391 → 7706dbc4e987f17b37351d01440bb88560430391\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 7706dbc4e987f17b37351d01440bb88560430391 --head 7706dbc4e987f17b37351d01440bb88560430391 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
index b20046501bd02031a118ddfc99209bd06b64bc8d..889c70a5a75f32c98bb6861a5d9e227a065f6a54 100644
--- a/pkgs/by-name/go/gogup/package.nix
+++ b/pkgs/by-name/go/gogup/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogup";
-  version = "1.11.0";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "nao1215";
     repo = "gup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RiKlUk+VAyX3MtOsQmMxLNzfhK10M3/X+dveBLF+OrM=";
+    hash = "sha256-4KO7l12Dak3tbsMTabowH79sta16Twd6VSOsxO6F2vE=";
   };
 
-  vendorHash = "sha256-Ix+wzomD6udHKJgKXbC9MSBE7mokyWkomWcvZL+6pA0=";
+  vendorHash = "sha256-Acet0oIV8d1/6uOqxCOkF8fBp9Q9LCXLjmkDc5ixiQI=";
   doCheck = false;
 
   ldflags = [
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

✅ → ✅ · 1 package
- `gogup`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `gogup`
