From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to choose which program is in PATH when 2 packages provide the same binary name?
Date: Wed, 06 Sep 2017 23:37:34 +0000
Message-ID: <29063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29063
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.moreutils` and `pkgs.parallel` (GNU parallel) both provide a `parallel` executable.

When I have

```
environment.systemPackages = [
  pkgs.parallel
  pkgs.moreutils
];
```

then the one from `moreutils` seems to always "win" (be in my bash PATH, be the one in `/run/current-system/sw/bin/parallel`).

How can I override, in general, which executable is in PATH when 2 packages provide the same executable?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29063
