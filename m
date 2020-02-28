From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env update changes dust package
Date: Fri, 28 Feb 2020 13:09:47 +0000
Message-ID: <81288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81288
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have installed the du-dust package by attribute name (because if I install by name I get the wrong package), but when I run nix-env -u it gets swapped out for an entirely different dust package.

**To Reproduce**
Steps to reproduce the behavior:

```
$ nix-env -qaP dust
nixpkgs.dust     dust-0-91
nixpkgs.du-dust  dust-0.4.4
$ nix-env -i dust
installing 'dust-0-91'
$ nix-env -e dust
uninstalling 'dust-0-91'
$ nix-env -iA nixpkgs.du-dust
installing 'dust-0.4.4'
$ nix-env -q --description dust
dust-0.4.4  du + rust = dust. Like du but more intuitive
$ nix-env -u
upgrading 'dust-0.4.4' to 'dust-0-91'
$ nix-env -q --description dust
dust-0-91  Provides tooling around pixie, e.g. a nicer repl, running tests and fetching dependencies
```

**Expected behavior**

I would expect the du-dust package to be upgraded if a new version is available, no-op otherwise.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.2-050502-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(frijters): `"nixpkgs-20.09pre214776.ca353185084"`
 - nixpkgs: `/home/frijters/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.dust / nixpkgs.du-dust 

# a list of nixos modules affected by the problem
module:
```
Maybe @Infinisil  ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81288
