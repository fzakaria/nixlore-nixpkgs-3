From: "markandrus" <markandrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to install and use run-clang-tidy.py?
Date: Wed, 03 Jan 2018 18:52:08 +0000
Message-ID: <33386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33386
X-GitHub-Login: markandrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

How can I install and use run-clang-tidy.py? I've installed clang (also tried clang-tools), and I see run-clang-tidy.py in my Nix store, but I have no idea how to correctly get it on my `PATH`. It looks like the clang derivation may use [multiple outputs](https://github.com/NixOS/nixpkgs/blob/f171b95e446cd4ee5f3d2e758dce8237a9e9c5bc/pkgs/development/compilers/llvm/4/clang/default.nix#L52)? I'm not sure how to install a particular output, though. The following fails

```
$ nix-env -i clang.python
error: selector ‘clang.python’ matches no derivations
$ nix-env -iA nixpkgs.clang.python
error: attribute ‘python’ in selection path ‘nixpkgs.clang.python’ not found
$ nix-env -iA nixpkgs.llvmPackages.clang-python
error: attribute ‘clang-python’ in selection path ‘nixpkgs.llvmPackages.clang-python’ not found
```

Is there any easy way to discover the correct attribute? Or, given the path to `run-clang-tidy.py` in the Nix store, is there a way to lookup its corresponding attribute?

### Steps to reproduce

```
$ nix-env -i clang
$ find /nix -name run-clang-tidy.py
/nix/store/l52vx9bsw164cdllj3r1w4i21yyxyczj-clang-4.0.1-python/share/clang/run-clang-tidy.py
$ which run-clang-tidy.py
$ echo $?
1
```

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre122585.b212125b541"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33386
