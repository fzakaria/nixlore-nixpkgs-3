From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duply: No module named cryptography.hazmat.backends
Date: Tue, 30 Aug 2016 08:55:45 +0000
Message-ID: <18112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18112
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running duply with the sftp backend it throws the error

`BackendException: Could not initialize backend: No module named cryptography.hazmat.backends
09:42:15.986 Task 'BKP' failed with exit code '23'.`
### Steps to reproduce

`nix-shell --pure -p duply --run 'duply test create; mkdir -p source; mkdir -p target; echo SOURCE="$PWD/source`
`TARGET=sftp://localhost/$PWD/target`
`TARGET_PASS=''" > ~/.duply/test/conf; duply test backup' -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz`
## Technical details
- System: 16.09pre89501.898edb0 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre89501.898edb0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18112
