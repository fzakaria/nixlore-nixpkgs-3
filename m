From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hiddify-app: init at 5.9.15
Date: Wed, 16 Dec 2026 12:22:42 +0000
Message-ID: <603179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603179
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216122242.CsxAHgJMw9Mk8pZgu4Tq2ztd2nqEZev3u-n4BveHPAM@z>

Re-adds `hiddify-app`, which was removed in #435187 (2025-08) as unmaintained and with a problematic license.

- Package: `hiddify-app`
- Version: 5.9.15
- Upstream has active releases again (5.9.15, November 2026).
- License: unfree (GPL-3.0 with additional restrictions)
- Packages the official Linux x64 AppImage with `appimageTools.wrapType2`.
- Removes the `hiddify-app` removed-package alias from `pkgs/top-level/aliases.nix`.

### Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A hiddify-app --impure` succeeds on `x86_64-linux`.
- The built `hiddify-app` launches and starts its core.

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603179
base-commit: a50f2b43c991a2de3cb71cd9ec11ca38fe79e036
