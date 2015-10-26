From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamviewer: fix the expressions
Date: Mon, 26 Oct 2015 18:46:55 +0000
Message-ID: <10631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10631
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

teamviewerd attempts to write to logfiles/configfiles that are in the store, the symlinks solve that issue
and the fixupPhase undid some rpath fixes, so i had to move that to after fixupPhase

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10631
base-commit: bad15da9242209e8c84451f9e8a41c6c00667933
