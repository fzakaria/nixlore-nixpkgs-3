From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] yarn2nix error handling improvements
Date: Sat, 05 May 2018 00:12:58 +0000
Message-ID: <39992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39992
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[`package.json` files can specify local paths as dependencies](https://docs.npmjs.com/files/package.json#local-paths), and yarn creates corresponding entries in the yarn.lock file for them.  Currently yarn2nix errors when processing those entries, but still exits with a zero status.  This means that `yarn2nix.mkYarnPackage` writes an incomplete and unparseable nix file to the store and then tries to read it, with an error like `error: syntax error, unexpected $end, at /nix/store/76ml5lgvrc41b5c4y8jsy1iw8z50cw8s-yarn.nix:3081:6`.

One way to reproduce:

```
$ git clone git@github.com:yarnpkg/yarn.git
# ...
$ cd yarn 
$ nix run -f channel:nixos-unstable yarn2nix -c yarn2nix
# ...
    {
      name = "eslint-plugin-relay-0.0.21.tgz";
      path = fetchurl {
        name = "eslint-plugin-relay-0.0.21.tgz";
        url  = "https://registry.yarnpkg.com/eslint-plugin-relay/-/eslint-plugin-relay-0.0.21.tgz";
        sha1 = "fbda01bd783aa7ed9eb0effe410049911e1449ef";
      };
    }
(node:62298) UnhandledPromiseRejectionWarning: Unhandled promise rejection (rejection id: 1): TypeError: Cannot read property 'split' of undefined
$ echo $?
0
```

I don't know what the policy around the yarn2nix version number is; sorry if I was wrong to bump it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39992
base-commit: b1e20c9d4eb052059c01c8f842a7539a940284f2
