From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: swiftshader broken, enable_swiftshader has no effect
Date: Wed, 13 Jun 2018 11:14:44 +0000
Message-ID: <41918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41918
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In https://github.com/NixOS/nixpkgs/pull/29335 the copying of Chromium's swiftshader `.so` files was removed:

```diff
-cp -v "$buildPath/swiftshader/"*.so "$libExecPath/swiftshader/"
```

[due to an accident after it being defaulted to false](https://github.com/NixOS/nixpkgs/pull/29335#issuecomment-396750813).

This [breaks](https://github.com/NixOS/nixpkgs/pull/29335#issuecomment-396283609) the effect of `enable_swiftshader = true`; it has no effect.

We should do that copy exactly when `enable_swiftshader = true`.


### Steps to reproduce

1. Build chromium with `enable_swiftshader = true`
2. Run with `/nix/store/....-chromium-66.0.3359.181/bin/chromium --user-data-dir=/tmp/nix-chromium-temp-data-dir --use-gl=swiftshader`
3. See in `chrome://gpu` that SwiftShader is not shown, and WebGL is broken

---

CC @bendlas @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41918
