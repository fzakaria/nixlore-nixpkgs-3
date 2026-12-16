From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slimjet: init at 52.0.1.0
Date: Wed, 16 Dec 2026 12:18:41 +0000
Message-ID: <603176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603176
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Slimjet web browser from the vendor's official Debian package.

- Package: `slimjet`
- Version: 52.0.1.0
- License: unfree (binary redistribution)
- Replaces the bundled `libffmpeg.so` with `nwjs-ffmpeg-prebuilt` 0.121.0 (matching Chromium 158) so H.264/AAC/MP3 playback works.
- Runs the vendor binary in `buildFHSEnv`; the vendor launcher is not used because it requires a setuid sandbox helper.

### Testing

- `NIXPKGS_ALLOW_UNFREE=1 nix-build -A slimjet --impure` succeeds on `x86_64-linux`.
- `slimjet --version` reports `FlashPeak Slimjet 158.0.8127.89`.

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603176
base-commit: 768c2a66f0d8cdd4cef66495f9ec2779579bfe45
