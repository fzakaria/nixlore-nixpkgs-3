From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken bootstrap nix installation, doesn't create the user profile directory
Date: Wed, 11 Mar 2015 11:19:53 +0000
Message-ID: <6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6757
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the x86-64 binary tarball:

```
$ mkdir -m 0755 /nix && chown luca /nix
$ ./install
performing a single-user installation of Nix...
copying Nix to /nix/store..........................
initialising Nix database...
installing ‘nix-1.8’
building path(s) ‘/nix/store/l1jay99nhry9n4y1d7wij405q8rp2p9p-user-environment’
created 6 symlinks in user environment
error: opening lock file ‘/nix/var/nix/profiles/per-user/luca/default.lock’: No such file or directory
./install: unable to install Nix into your default profile
```

Doing `mkdir /nix/var/nix/profiles/per-user/luca` fixes the problem.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6757
