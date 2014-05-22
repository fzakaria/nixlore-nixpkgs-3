From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fhs-chrootenv (steam): support directly using users other than root, fix sound support, fix /run/user
Date: Thu, 22 May 2014 20:03:18 +0000
Message-ID: <2720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2720
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/run/user/1000 was not mounted => --rbind
chroot did not have XDG_RUNTIME_DIR set => no sound when using PA
chroot had to be launched as root and then it couldn't automatically determine XDG_RUNTIME_DIR => launch it was your own user now

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2720
base-commit: 925a016113aa54acf468ebb8ef1b3a9ebb640207
