From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bind builtin not found when running tmux in nix-shell
Date: Wed, 19 Sep 2018 00:43:35 +0000
Message-ID: <46876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46876
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`bind` (shell builtin) is missing if running `tmux` from `nix-shell`.
I found this because I have `bind Space:magic-space` in my `.bashrc`

A normal shell (urxvt)
```
[wizzup@ ~]$ type bind
bind is a shell builtin
```

Still no problem within nix-shell
```
[wizzup@ ~]$ nix-shell -p hello

[nix-shell:~]$ type bind
bind is a shell builtin
```

Problem when running `tmux` inside `nix-shll`
```
[nix-shell:~]$ tmux

bind: command not found
[wizzup@ ~]$
```

Running `tmux` outside `nix-shell` have no problem.

### Steps to reproduce

```
$ nix-shell -p hello --run 'tmux'
bind: command not found
[wizzup@ ~]$ type bind
bash: type: bind: not found

$ nix-shell -p hello --command 'tmux'
bind: command not found
[wizzup@ ~]$ type bind
bash: type: bind: not found
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 19.03pre152634.218ce4de508 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46876
