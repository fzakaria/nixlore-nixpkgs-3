From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix broken perl build due to impurity and glibc-locales build with arbitrary nix store path
Date: Sun, 24 Nov 2013 20:32:12 +0000
Message-ID: <1273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1273
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl build has an impurity (Issue #386), this fix resolves it. 

Also, if I build glibc-locales with non standard nix store location, the build is not successful due to a bug in locales.nix. This is a fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1273
base-commit: 18685b7d449e25750fa924142ca192445b18dd25
