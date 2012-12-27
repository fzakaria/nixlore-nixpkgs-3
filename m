From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set CONFIG_SHELL to stdenv.shell in default builder
Date: Thu, 27 Dec 2012 14:29:52 +0000
Message-ID: <233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are cases where chroot builds are not practical (for example, when you are still building stdenv on a platform not supported by Hydra). ./configure will take /bin/bash as shell before checking PATH, but this can be overriden with CONFIG_SHELL environment variable.

Maybe it is a good idea to set this variable? Or maybe just for stdenv and nix dependencies (afterwards it is possible to use chroot builds)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233
