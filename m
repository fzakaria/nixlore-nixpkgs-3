From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patch-shebangs.sh should not use inputs from nativeBuildInputs
Date: Sat, 30 Jun 2018 03:14:32 +0000
Message-ID: <42801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42801
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running into this with git. Basically we don't want nativeBuildInputs to wind up in the closure. Git uses Perl as a native build input but it will wind up in the closure even when perlSupport is false.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42801
