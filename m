From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs as service -> replace emacs by emacsclient in relevant .desktop file
Date: Fri, 13 Oct 2017 20:25:09 +0000
Message-ID: <30396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30396
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When `emacs` is enabled as per user service, it would be sane to make `emacsclient` the application which is run when emacs' .desktop file ist started. Maybe this could be optional, so that the user can choose. Practical, this means to replace `Exec=emacs %F` by `emacsclient -nc %F` (`-c` to open a new frame, `-n` to disable `Waiting for Emacs...`  message) inside of `$emacs/share/applications/emacs.desktop`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30396
