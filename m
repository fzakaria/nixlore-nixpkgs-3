From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Thu, 16 Feb 2023 14:22:55 +0000
Message-ID: <57602.c1433164915@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-1433164915
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I was hit by the problem of sway not sourcing `/etc/profile`

As most environment variables probably get set by `pam_env`, but `SSH_AUTH_SOCK` is set by a bash snippet run in `/etc/profile`: https://github.com/NixOS/nixpkgs/blob/c43f676c938662072772339be6269226c77b51b8/nixos/modules/programs/ssh.nix#L348-L353 I found it because `vscode` would fail to connect via ssh when launched outside a shell ( https://github.com/microsoft/vscode-remote-release/issues/8043 ), as `SSH_AUTH_SOCK` had not been set.

An ad-hoc solution is the following:
```nix
  programs.sway.extraSessionCommands = ''
    source /etc/profile
  ''
```

My guessings are that:
- X11 WM's do this sourcing in some sort of xsession init script (?)
- Wayland DE's exec bash internally (?)

---

And on a side note, should we wrap sway to get this env, or should sway itself exec bash to get this environment?
