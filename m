From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Don't kill kthreads during bootup
Date: Fri, 06 May 2016 15:10:08 +0000
Message-ID: <15275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15275
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses #15226 and fixes killing of processes before switching from the initrd to the real root.

Right now, the `pkill` that is issued not only kills user space processes but also sends a `SIGKILL` to kernel threads as well. Usually these threads ignore signals, but some of these processes do handle signals, like for example the `md` module, which happened in #15226.

It also adds a small check for the `swraid` installer test and a standalone test which checks on just that problem, so in the future this shouldn't happen again.

Cc: @edolstra, @viric, @dezgeg, @grahamc, @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15275
base-commit: e341771fc836d241066f924784b3ed144e4e96a3
