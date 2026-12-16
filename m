From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] srware-iron: init at 159.0.8350-0
Date: Wed, 16 Dec 2026 12:19:19 +0000
Message-ID: <603177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603177
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the SRWare Iron web browser from the vendor's official Debian package.

- Package: `srware-iron`
- Version: 159.0.8350-0
- License: unfree (binary redistribution)
- Runs the vendor binary in `buildFHSEnv`, with its own profile directory, desktop entry and icon.
- Does not use the vendor launcher, which writes a `chromium-devel.desktop` into the home directory.

### Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A srware-iron --impure` succeeds on `x86_64-linux`.
- `srware-iron --version` reports `Chromium 159.0.8350.0`.

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603177
base-commit: 768c2a66f0d8cdd4cef66495f9ec2779579bfe45
