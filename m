From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git is at 2.23.0 but `git --version` says 2.16.2 ?
Date: Mon, 04 Nov 2019 06:52:35 +0000
Message-ID: <72764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72764
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[cole@xeep:/nix/var/nix/profiles]$ git --version
git version 2.16.2

[cole@xeep:~/code/nixcfg/modules]$ which git
/nix/var/nix/profiles/default/bin/git

[cole@xeep:/nix/var/nix/profiles]$ ls -al $(readlink $(which git))
-r-xr-xr-x 2 root root 2505000 Dec 31  1969 /nix/store/4c12r17gwha2hh6gvc6y2i0s6ckjc09y-git-2.16.2/bin/git

[cole@xeep:/nix/var/nix/profiles]$ cd ~/code/nixpkgs

[cole@xeep:~/code/nixpkgs]$ nix-build -A git
/nix/store/csdcd0jx5skjvcca7kg380vrxx651hc4-git-2.23.0

[cole@xeep:~]$ nix-env -q


```

And I have this in my config:
```
environment.systemPackages = with pkgs; [
  ...
  git
  ...
];
```

Am I doing something wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72764
