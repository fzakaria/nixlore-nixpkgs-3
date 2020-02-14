From: "scoates" <scoates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipenv won't install on current nixpkgs-unstable
Date: Fri, 14 Feb 2020 04:24:10 +0000
Message-ID: <80087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80087
X-GitHub-Login: scoates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nix-shell -p python3 -p pipenv` fails.

This is because of `from pip._internal.cli.main import main', "ModuleNotFoundError: No module named 'pip._internal.cli.main'"` which was previously addressed in #71178.

I've been having trouble with pipenv on my main machine (MacOS 10.15/Catalina with [/nix provisioned via @steshaw's method](https://github.com/steshaw/catalina-nix-upgrade)) for the past little bit, and I thought I had an isolated problem. Today, I fired up a spare Macbook Pro and installed 10.15, fresh, used the same method for `/nix`, and ran through the regular [`curl https://nixos.org/nix/install | sh` method](https://nixos.org/nix/download.html). It failed there too.

Here is a [full log of this command](https://paste.website/p/ee57ccf8-a020-47d5-9425-b66db895b8e9.txt) on a fresh nix install.

**To Reproduce**

Steps to reproduce the behavior:
1. `nix-shell -p python3 -p pipenv`

**Expected behavior**

A working `pipenv`. What I actually got is at the end of the above-linked [log](https://paste.website/p/ee57ccf8-a020-47d5-9425-b66db895b8e9.txt).

**Screenshots**
![](https://scoates-captured.s3.amazonaws.com/rOzfK8Z9.png)

**Additional context**
Brand new nix install. No local overlays. Not even anything installed with `nix-env -i …`.

Nix channel is:

```
sean@saarcosm ~ % nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

**Metadata**
```
sean@saarcosm ~ % nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/01ksiwn033npsbhkpj4n6kf8z2inkrmn-nix-info
  /nix/store/wjm15sdvqrpkbxn4hmz1s3hjnsxg5gcd-DarwinTools-1
copying path '/nix/store/wjm15sdvqrpkbxn4hmz1s3hjnsxg5gcd-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/01ksiwn033npsbhkpj4n6kf8z2inkrmn-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.3.0, macOS 10.15.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(sean): `"nixpkgs-20.03pre212770.cc1ae9f21b9"`
 - nixpkgs: `/Users/sean/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80087
