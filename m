From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: building manual don't work as described
Date: Tue, 17 Mar 2020 14:30:36 +0000
Message-ID: <82783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82783
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I searched the manual how to build the manual. I found `system.build.manual.manualHTML`.

https://nixos.org/nixos/manual/index.html#sec-building-parts

The chapter is called "Building Specific Parts of NixOS" but it's first sentence says "build specific parts of your NixOS configuration". That is not necessarily the same thing. Please clearify.

The part of NixOS i want to build is the manual, but my config is irelevant for that.

So having this error is stupid and bad UX.

```
[davidak@ethmoid:~/code/nixpkgs/nixos]$ nix-build -A config.system.build.manual.manualHTML
error: getting status of '/root/nixos-config/machines/ethmoid/configuration.nix': Permission denied
```

Sure i then found the correct method:

https://nixos.org/nixos/manual/index.html#sec-writing-docs-building-the-manual

It says "You can quickly validate your edits with make:" but again i get an error. It don't work when i follow the commands in the manual!

```
[davidak@ethmoid:~/code/nixpkgs/nixos/doc/manual]$ make
The program ‘make’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.gnumake
  nix-env -iA nixos.gnumake42
```

Unlike everyone else, we have nix-shell. Use it! Getting such an error following our manual is just stupid (or bad UX).

Then there is the command to actually build the manual!

```
[davidak@ethmoid:~/code/nixpkgs/nixos/doc/manual]$ nix-build nixos/release.nix -A manual.x86_64-linux
error: getting status of '/home/davidak/code/nixpkgs/nixos/doc/manual/nixos/release.nix': No such file or directory
```

Again, following the manual leads to an error! There are 3 commands in this section and 2 fail!!! (doctests would be cool)

This is one reason why people don't contribute to the manual. It just don't work (as documented).

**To Reproduce**
Steps to reproduce the behavior:
1. follow the manual

**Expected behavior**
things work

**Metadata**
Current manual version is 19.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82783
