From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Sat, 08 Sep 2018 21:19:12 +0000
Message-ID: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`lightdm` is not that light for automatic logins: it runs two processes three threads each (while slim runs one of each) all of which stay in memory even after login is finished. Meanwhile, `auto` users usually want the display manager to get out of their way, not to pollute their system with six useless threads.  Moreover, the closure size of slim+theme in its default config in NixOS is 53M, while the similar closure size of lightdm+greeter+theme is 254M.

###### Things done

- [X] This is how it was before #30890.
- [X] Writing this from a system with this applied.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46396
base-commit: 113f4d7b445e90b17a636584bbda40155baa3409
