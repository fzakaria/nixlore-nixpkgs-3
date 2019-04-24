From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Low priority][Info] Output of ps inside init scripts of zsh- zshrc
Date: Wed, 24 Apr 2019 10:13:10 +0000
Message-ID: <60153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60153
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A lot of people had a similar issue so noting it here so they can reach here.
`zsh` gives "weird" output for `ps- o cmd,pid` in NixOS (fine in Arch et al). 
You'd expect something like `.../zsh` (how it happens in other OSs but what you get is: `/run/current-system/sw/bin/`

### Steps to reproduce

```
#ps -o cmd, pid inside zshrc
CMD                           PID
/run/current-system/sw/bin/  4991
ps -o cmd,pid                5013
```

### Solution is to use

```
#ps -p $$ inside zshrc
  PID TTY          TIME CMD
 4991 pts/0    00:00:00 zsh
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.111, NixOS, 18.09.2505.46d3867a08a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2505.46d3867a08a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60153
