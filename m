From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode: No such file or directory with User Env
Date: Tue, 16 Apr 2019 15:54:18 +0000
Message-ID: <59725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59725
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have the latest version of VSCode installed (`nixpkgs` channel). I tried running `code` in my shells (zsh, bash, sh) and all of them failed with this error:

```
$ ~/ code
-f: No such file or directory
dirname: missing operand
Try 'dirname --help' for more information.
/nix/store/nhfb7dsg4h010nqh7a64cd3v96yvjp9v-vscode-1.33.0/bin/.code-wrapped: line 35: /../code: No such file or directory
```

My `dirname` version: `dirname (GNU coreutils) 8.29`.

**However**, `nix-shell -p vscode --run "code"` runs fine. What could possibly be interfering?

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.107, NixOS, 18.09.2367.15f08994517 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(max): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - channels(root): `"nixos-18.09.2505.46d3867a08a, nixos-hardware, unstable-19.03pre166740.422b6bd489a"`
 - nixpkgs: `/home/max/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59725
