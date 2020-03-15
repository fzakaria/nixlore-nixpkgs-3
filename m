From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.adv_cmds fails to build
Date: Sun, 15 Mar 2020 08:40:14 +0000
Message-ID: <82640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82640
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The [`darwin.adv_cmds`](https://github.com/NixOS/nixpkgs/blob/47f61c9d7f116701ad9ca0d4b894ebb5f36ef5cf/pkgs/os-specific/darwin/apple-source-releases/default.nix#L243) package fails to build on both `master`, `release-20.03` and `release-19.09`.

Hydra:

* https://hydra.nixos.org/job/nixpkgs/nixpkgs-20.03-darwin/darwin.adv_cmds.x86_64-darwin

* https://hydra.nixos.org/job/nixpkgs/trunk/darwin.adv_cmds.x86_64-darwin

**To Reproduce**
```
$ cd nixpkgs
$ git checkout master
$ git pull
$ nix-build -A darwin.adv_cmds
...
    /nix/store/y4k1kzwlpxi5gwi9d8854cika2crypmq-Toolchains/XcodeDefault.xctoolchain/usr/bin/dsymutil /private/var/folders/5h/b11m6fxj2tqgbxwz5bgjy42c0000gn/T/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/locale -o /private/var/folders/5h/b11m6fxj2tqgbxwz5bgjy42c0000gn/T/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/locale.dSYM
error: cannot parse the debug map for '/private/var/folders/5h/b11m6fxj2tqgbxwz5bgjy42c0000gn/T/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/locale': No such file or directory

** BUILD FAILED **

The following build commands failed:
    GenerateDSYMFile /private/var/folders/5h/b11m6fxj2tqgbxwz5bgjy42c0000gn/T/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/locale.dSYM /private/var/folders/5h/b11m6fxj2tqgbxwz5bgjy42c0000gn/T/nix-build-adv_cmds-osx-10.11.6.drv-0/adv_cmds-163/Products/Release/locale
(1 failure)
builder for '/nix/store/zipwrp6qvawym1y4wyznyqh55glwa0vb-adv_cmds-osx-10.11.6.drv' failed with exit code 1
error: build of '/nix/store/zipwrp6qvawym1y4wyznyqh55glwa0vb-adv_cmds-osx-10.11.6.drv' failed
```


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(bas): `"nixpkgs-19.09pre191265.c4adeddb5f8"`
 - nixpkgs: `/Users/bas/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: darwin.adv_cmds
# a list of nixos modules affected by the problem
module:
```

CC @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82640
