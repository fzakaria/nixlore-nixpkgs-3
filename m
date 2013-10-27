From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment.pathsToLink seems broken
Date: Sun, 27 Oct 2013 15:59:14 +0000
Message-ID: <1129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1129
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `programs.bash.enableCompletion = true;` configured in my configuration.nix file. This setting adds bash-completion related paths to the pathsToLink option:

```
# nixos-option environment.pathsToLink
[ ... "/etc/bash_completion.d" "/share/bash-completion" ... ]
```

Now, `systemd` is part of the system environment, and it does provide bash completion files:

```
# ls -l /nix/store/qj1gw97hw8q3yb4jd18k47drpzmafw3n-systemd-203/share/bash-completion/completions/
total 48
-r--r--r-- 3 root root 1986 Jan  1  1970 hostnamectl
-r--r--r-- 3 root root 4765 Jan  1  1970 journalctl
-r--r--r-- 3 root root 2555 Jan  1  1970 localectl
-r--r--r-- 3 root root 3991 Jan  1  1970 loginctl
-r--r--r-- 3 root root 9242 Jan  1  1970 systemctl
-r--r--r-- 3 root root 2623 Jan  1  1970 systemd-analyze
-r--r--r-- 3 root root 3438 Jan  1  1970 systemd-coredumpctl
-r--r--r-- 3 root root 2561 Jan  1  1970 timedatectl
-r--r--r-- 3 root root 3797 Jan  1  1970 udevadm
```

However, these files don't show up in the generated system derivation:

```
# ls -l /run/current-system/sw/{etc,share}/bash*
ls: cannot access /run/current-system/sw/etc/bash*: No such file or directory
ls: cannot access /run/current-system/sw/share/bash*: No such file or directory
```

Now, when I add a _second package_ to the system that provides bash completion files, i.e. by adding 

```
environment.systemPackages = [ pkgs.glib ];
```

to configuration.nix, then the completion files from _both_ packages suddenly appear in the system:

```
# ls -l /run/current-system/system/sw/{etc,share}/bash*
/nix/store/72mliw24qgn0zid53vnp84sn8hhy7px6-nixos-13.10pre-git
ls: cannot access /run/current-system/system/sw/etc/bash*: No such file or directory
/run/current-system/system/sw/share/bash-completion:
total 4
dr-xr-xr-x 2 root nixbld 4096 Jan  1  1970 completions
```

In other words, `environment.pathsToLink` seems to work for directories that occur in more than one package, but it doesn't work for directories that occur in exactly one package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1129
