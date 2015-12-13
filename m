From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lightdm: allow `dm-tool lock` to work properly
Date: Sun, 13 Dec 2015 19:19:47 +0000
Message-ID: <11686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11686
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #5038.

The `dm-tool lock` command fails to work for reasons described in #5038:
it tries passing arguments to the xserver command, but the wrapper
throws the arguments away and replaces them with different arguments.

I fixed this by specifying the xserver args in the lightdm.conf file and
having the wrapper pass them through.  This works for lightdm on
startup, and also works for `dm-tool lock` when it later passes a
different set of arguments to start a separate X server on another
display.

Ping @ocharles @wkennington, who are listed as maintainers of the lightdm package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11686
base-commit: 04422bb3ca8f1c09ac45817f6926199f9bfbf84f
