From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Androidenv fixes
Date: Sat, 17 Aug 2019 09:18:05 +0000
Message-ID: <66747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66747
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see the individual commit messages.

Use this to test commit `androidenv: Fix deployment of google_apis* system images`:
```bash
emu=$(nix-build --no-out-link - <<'EOF'
with (import /tmp/nixpkgs {});
androidenv.emulateApp {
  name = "google_apis_system";
  platformVersion = "28";
  abiVersion = "x86_64";
  systemImageType = "google_apis_playstore";
}
EOF
)
$emu/bin/run-test-emulator
```
cc @svanderburg

###### Things done
All of them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66747
base-commit: 2d0a2044b3cc2e3ca93588aa49a0d7229dbe3ab6
