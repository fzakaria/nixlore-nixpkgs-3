From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: don't use manpath(1) from PATH in functions/man.fish
Date: Tue, 02 Feb 2016 01:56:57 +0000
Message-ID: <12762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12762
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this'd invoke my command-not-found handler (and if you have `NIX_AUTO_RUN` enabled, it'd work, but occasionally download manpath afresh when you just wanted a manpage).
This doesn't really fix `manpath(1)` erroring out on NixOS (`can't open the manpath configuration file /etc/man_db.conf`), but that's a pre-existing issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12762
base-commit: eeb3600e55649f143291aafcf86538f43f517f4f
