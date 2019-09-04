From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wtf: Needs `infocmp` for some terminals
Date: Wed, 04 Sep 2019 12:50:56 +0000
Message-ID: <68103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68103
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
wtf uses the tcell module (https://github.com/gdamore/tcell) for terminal manipulation. For many terminals, this Go module has "terminfo" information build in for most frequently used terminals.

For non-supported terminals, it calls out to ncurses' `infocmp` tool and parses it's output.

This fails when you happen to use such a terminal.

**To Reproduce**
Steps to reproduce the behavior:
1. start `termite`
2. `export TERM=termite` # official termcap entry
3. `wtf`

```console
$ ~/.nix-profile/bin/wtf                                                               
Error: exec: "infocmp": executable file not found in $PATH
```

**Expected behavior**
It should be able to find `infocmp` and start.

**Additional context**
Same as #66583 fixed by #66817.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.173426.541d9cce8af (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(claudio): `"nixos-19.03.173426.541d9cce8af, unstable-19.09pre186857.239fffc90d7"`
 - channels(root): `"nixos-19.03.173426.541d9cce8af, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68103
