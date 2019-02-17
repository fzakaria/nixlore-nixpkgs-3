From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termtosvg does not work in nix-shell
Date: Sun, 17 Feb 2019 00:03:40 +0000
Message-ID: <55921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55921
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Best described with a `termtosvg`-svg, right? :laughing:  But github does not let me use SVGs, so here's the output:

### Steps to reproduce

```
$ nix-shell -p termtosvg
nix-shell > termtosvg

Created user configuration file: /home/m/.config/termtosvg/termtosvg.ini
Recording started, enter "exit" command or Control-D to end
bash: set: vi: invalid option name
bind: command not found
bash: shopt: histverify: invalid shell option name
bash: shopt: histreedit: invalid shell option name
complete: command not found
bind: command not found
complete: command not found
complete: command not found
complete: command not found
complete: command not found
complete: command not found
complete: command not found
[...printed in a loop until CTRL-C ]
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.2137.168cbb39691 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2137.168cbb39691"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


BTW: Works after installing with `nix-env -iA nixos.termtosvg`! So this issue might actually be irrelevant! Feel free to close if it is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55921
