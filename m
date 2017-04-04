From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should buildFHSUserEnv set ACLOCAL_PATH?
Date: Tue, 04 Apr 2017 12:32:46 +0000
Message-ID: <24620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24620
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using autotools with `buildFHSUserEnv`, aclocal won't look into directory /usr/share/aclocal.
`aclocal --print-ac-dir` prints `/nix/store/...-automake-1.15/share/aclocal`.

Currently you have to set ACLOCAL_PATH manually to make it find those files.

## Technical details

* System: 17.09.git.08c87ee (Hummingbird)
* Nix version: 1.12pre4997_1351b0d
* Nixpkgs version: 17.09.git.08c87eed00

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24620
