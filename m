From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: web-ext does not work
Date: Thu, 10 May 2018 05:17:22 +0000
Message-ID: <40271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40271
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to run web-ext results in a TypeError.

### Steps to reproduce
```
$ nix-shell -p nodePackages.web-ext --run 'web-ext --version'
/nix/store/ya9dwhy7xdckhpfgax59bfxc0lw10wyb-node-web-ext-2.6.0/lib/node_modules/web-ext/node_modules/chalk/index.js:72
ansiStyles.color.closeRe = new RegExp(escapeStringRegexp(ansiStyles.color.close), 'g');
                                                                         ^
TypeError: Cannot read property 'close' of undefined
    at Object.<anonymous> (/nix/store/ya9dwhy7xdckhpfgax59bfxc0lw10wyb-node-web-ext-2.6.0/lib/node_modules/web-ext/node_modules/chalk/index.js:72:74)
    at Module._compile (module.js:577:32)
    at Object.Module._extensions..js (module.js:586:10)
    at Module.load (module.js:494:32)
    at tryModuleLoad (module.js:453:12)
    at Function.Module._load (module.js:445:3)
    at Module.require (module.js:504:17)
    at require (internal/module.js:20:19)
    at Object.<anonymous> (/nix/store/ya9dwhy7xdckhpfgax59bfxc0lw10wyb-node-web-ext-2.6.0/lib/node_modules/web-ext/node_modules/pino/pretty.js:5:13)
    at Module._compile (module.js:577:32)
```
## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132229.7cbf6ca1c84 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - channels(delta): `"nixpkgs-18.03.132275.2352d46904d, nixpkgs-unstable-18.09pre139198.9d0b6b9dfc9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40271
