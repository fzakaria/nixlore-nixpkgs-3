From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: screenfetch does not work on Darwin
Date: Sat, 18 Nov 2017 08:47:18 +0000
Message-ID: <31790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31790
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
screenfetch is a bash script designed to run as-is on most FHS compliant linux distro and on MacOS.

 The derivation does not evaluate on Mac because of `procps` dependency, but even when that dependency is removed the script is still wrapped and cannot access system binaries to gather MacOS info.

Tested both on Sierra and High Sierra
### Steps to reproduce

nix-env -iA nixpkgs.screenfetch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31790
