From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh: move setEnvironment stuff to zprofile
Date: Wed, 09 May 2018 13:04:28 +0000
Message-ID: <40223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40223
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.zshenv is always sourced, meaning it'll override all local environment variables with their system defaults.
It'll also make your shell startup 0.000000000<etc>0001ms slower.
.zprofile is only sourced for login shells, meaning users who set environment stuff in the .xprofile will get to keep their modifications.

The current xsession script will already source /etc/profile so all envs will still be avaiable from X.

We should probably use /etc/environment instead of a per-shell global default though IMO

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40223
base-commit: 2ea084ec3af492ee75b54b6a0a40f3ca113b57ec
