From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install any package: unexpected $undefined error
Date: Wed, 27 Jun 2018 09:18:54 +0000
Message-ID: <42642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42642
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't install any package from the `nixpkgs` repository anymore. The culprit seems to be the `citrix-receiver` package.

### Steps to reproduce

```
% git checkout b0181718cb5b3f4
% cd nixpkgs/
% nix-env -f . -i hello
error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /home/smaret/Dev/nixpkgs/pkgs/applications/networking/remote/citrix-receiver/default.nix:212:34
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.16.0-5-amd64, Debian GNU/Linux, 8 (jessie)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.2`
 - nixpkgs: `/nix/store/x3amdcd8jcc1n0p0kf6w85f8hyyvsh51-ciment-channel/ciment-channel`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42642
