From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Environment variables and ~/.xsession regression on 19.03
Date: Fri, 12 Apr 2019 15:26:35 +0000
Message-ID: <59360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59360
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After upgrading to 19.03, Emacs can't find `SSH_AUTH_SOCK` set by gpg-agent if started from `~/.xsession`.

In Emacs, M-x `getenv SSH_AUTH_SOCK` returns no match. However, in M-x shell, `printenv SSH_AUTH_SOCK` finds it. It's set properly in non-graphical shells too. However, processes started by Emacs (e.g. git) can't find the ssh agent.

This is a change/regression from 18.09.


### Steps to reproduce
```
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
  services.xserver.enable = true;
```

~/.xsession:
```
exec emacs -q
M-x getenv SSH_AUTH_SOCK (no match)
M-x shell printenv SSH_AUTH_SOCK
```


## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172138.5c52b25283a"`
 - channels(alex): `"unstable-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59360
