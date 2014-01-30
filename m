From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Thu, 30 Jan 2014 03:35:26 +0000
Message-ID: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If nix store is on AFS file system, ncurses build fails since terminfo generation tries to hardlink beyond file system boundary. By adding --enable-symlinks in configure flag, the build is successful.  

Reference discussion: 
http://lists.bestpractical.com/pipermail/shipwright/2010-June/000029.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1633
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
