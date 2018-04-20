From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: using zsh shell for root:zsh compinit: insecure files, run compaudit for list
Date: Fri, 20 Apr 2018 05:47:31 +0000
Message-ID: <39189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39189
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I connect to my nixops VM, I get
`zsh compinit: insecure files, run compaudit for list.`
which I do and it returns:
```
/run/current-system/sw/share/zsh/site-functions/_bootctl
/run/current-system/sw/share/zsh/site-functions/_busctl
/run/current-system/sw/share/zsh/site-functions/_coredumpctl
/run/current-system/sw/share/zsh/site-functions/_hostnamectl
/run/current-system/sw/share/zsh/site-functions/_journalctl
/run/current-system/sw/share/zsh/site-functions/_localectl
/run/current-system/sw/share/zsh/site-functions/_loginctl
/run/current-system/sw/share/zsh/site-functions/_machinectl
/run/current-system/sw/share/zsh/site-functions/_networkctl
/run/current-system/sw/share/zsh/site-functions/_sd_hosts_or_user_at_host
/run/current-system/sw/share/zsh/site-functions/_sd_machines
/run/current-system/sw/share/zsh/site-functions/_sd_outputmodes
/run/current-system/sw/share/zsh/site-functions/_sd_unit_files
/run/current-system/sw/share/zsh/site-functions/_systemctl
/run/current-system/sw/share/zsh/site-functions/_systemd
/run/current-system/sw/share/zsh/site-functions/_systemd-analyze
/run/current-system/sw/share/zsh/site-functions/_systemd-delta
/run/current-system/sw/share/zsh/site-functions/_systemd-inhibit
/run/current-system/sw/share/zsh/site-functions/_systemd-nspawn
/run/current-system/sw/share/zsh/site-functions/_systemd-resolve
/run/current-system/sw/share/zsh/site-functions/_systemd-run
/run/current-system/sw/share/zsh/site-functions/_systemd-tmpfiles
/run/current-system/sw/share/zsh/site-functions/_timedatectl
/run/current-system/sw/share/zsh/site-functions/_udevadm
```
According to https://unix.stackexchange.com/questions/383365/zsh-compinit-insecure-directories-run-compaudit-for-list , it is because these files are group writable.

Indeed they are, for instance:
```
root@server> ls -la /run/current-system/sw/share/zsh/site-functions/_udevadm                                                                                                                                                                                              
lrwxrwxrwx 1 root root 89 Jan  1  1970 /run/current-system/sw/share/zsh/site-functions/_udevadm -> /nix/store/8mii4rkzpmkcv3hyb4334sfm6jhjgscr-systemd-237/share/zsh/site-functions/_udevadm
```


### Steps to reproduce
I believe 
`  users.defaultUserShell = pkgs.zsh;`
might be enough ?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.0, NixOS, 18.09.git.c79cc93 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39189
