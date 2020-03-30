From: "thequicksort" <thequicksort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.setupcfg2nix doesn't build
Date: Mon, 30 Mar 2020 22:51:21 +0000
Message-ID: <83814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83814
X-GitHub-Login: thequicksort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`setupcfg2nix` had a small syntax error that prevented it from building. This was [fixed in master a few minutes ago](https://github.com/target/setupcfg2nix/pull/7) (thanks @shlevy 😄),  but still needs to be reflected in nixpkgs.

To fix this, I recommend either

1. Bumping `setupcfg2nix` to 2.0.1, then bumping the version in `nixpkgs/pkgs/development/tools/setupcfg2nix/info.nix` to match it.

or

2. Pointing the `nixpkgs/pkgs/development/tools/setupcfg2nix/info.nix` rev to master.

**To Reproduce**

Create an empty `setup.cfg` (its contents won't matter)
```shell 
touch setup.cfg
```
Enter Nix repl
```shell
$ nix repl
Welcome to Nix version 2.3.3. Type :? for help.

nix-repl> 
```
Import `nixpkgs`
```nix
pkgs=import <nixpkgs> {}
```
Import `setupcfg2nix`
```nix
setup2nix=import pkgs.setupcfg2nix
```
Try running  `setupcfg2nix`
```nix
setup2nix ./setup.cfg
```
Instead of building, the following error will be thrown:
```
 File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/_vendor/packaging/specifiers.py", line 579, in __init__
    parsed.add(Specifier(specifier))
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/_vendor/packaging/specifiers.py", line 84, in __init__
    raise InvalidSpecifier("Invalid specifier: '{0}'".format(spec))
setuptools.extern.packaging.specifiers.InvalidSpecifier: Invalid specifier: '">=3.6"'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "./setupcfg2nix/cli.py", line 43, in <module>
    main()
  File "./setupcfg2nix/cli.py", line 23, in main
    cfg = read_configuration(args.cfg)
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/config.py", line 61, in read_configuration
    ignore_option_errors=ignore_option_errors)
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/config.py", line 116, in parse_configuration
    options.parse()
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/config.py", line 426, in parse
    section_parser_method(section_options)
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/config.py", line 399, in parse_section
    self[name] = value
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/config.py", line 184, in __setitem__
    value = parser(value)
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/_vendor/packaging/specifiers.py", line 581, in __init__
    parsed.add(LegacySpecifier(specifier))
  File "/nix/store/110cqfw7ncbn4haynn8x8ziwzmr55dlg-python3.7-setuptools-45.2.0/lib/python3.7/site-packages/setuptools/_vendor/packaging/specifiers.py", line 84, in __init__
    raise InvalidSpecifier("Invalid specifier: '{0}'".format(spec))
setuptools.extern.packaging.specifiers.InvalidSpecifier: Invalid specifier: '">=3.6"'

```
**Expected behavior**

setup2nix is called on the ./setup.cfg package.

**Screenshots**

https://user-images.githubusercontent.com/14322653/77968953-6cdbd680-729d-11ea-8f02-830da5b12d54.png

**Additional context**

Fixed in `setupcfg2nix ` here: https://github.com/target/setupcfg2nix/pull/7

Depending on the existing conventions, I imagine a fix to this being either

1. Bumping version of `setupcfg2nix` to 2.0.1, then modifying [setupcfg2nix/info.nix](https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/development/tools/setupcfg2nix/info.nix) to reflect this.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/8pkkw458w4q00gp9yrcg95mxc72nzd85-nix-info
copying path '/nix/store/8pkkw458w4q00gp9yrcg95mxc72nzd85-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1062.18.1.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(thequicksort): `"nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/home/thequicksort/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- setupcfg2nix
- build-setupcfg

# a list of nixos modules affected by the problem
module:

- N/A
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83814
