From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Wed, 25 May 2016 12:48:35 +0000
Message-ID: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

tmux was broken on OSX by 60025e35248193b37dc5f6b5f18f8eb33bea2c3c because neither `XDG_RUNTIME_DIR` nor `/run/user/$(id -u)` exist. This PR sets TMUX_TMPDIR to either `XDG_RUNTIME_DIR` or `/tmp`.
- Built on platform(s)
  - [X] OS X

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15693
base-commit: 88a6ce17efabefd60d2db32f14df29ad32c14513
