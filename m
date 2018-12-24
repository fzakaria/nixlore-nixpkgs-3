From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris on mac needs some additions in the wrapper
Date: Mon, 24 Dec 2018 22:48:33 +0000
Message-ID: <52796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52796
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building idris binaries on OSX in bazel using idris from nixpkgs I needed to set a couple of env vars, these should really be in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/idris-modules/idris-wrapper.nix for darwin

### Steps to reproduce

Not sure how to reproduce without bazel but since bazel runs in its own sandbox, it has some issues if you don't explicitly provide GMP headers and use clang instead of gcc. So for example I have had to do this in my bazel run_shell command:
```
export IDRIS_CC="/nix/store/ikk8899vd9yigrw06rffxqx3pdj9n96l-clang-wrapper-5.0.2/bin/clang"
export NIX_x86_64_apple_darwin_CFLAGS_COMPILE="-I/nix/store/55d1i8mzy9q6q1d6vhyk865kghglgblz-gmp-6.1.2-dev/include"
```

`IDRIS_CC` is already set in idris-wrapper.nix however it should be clang on darwin, not gcc. Also GMP the library is mad available but not the header files, this needs the addition to `NIX_x86_64_apple_darwin_CFLAGS_COMPILE`.

I'm not sure how best to make this OS distinction, I've seen some discussions around how to make something different on darwin but the preferred use wasn't clear.

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-19.03pre160658.1bf18e4c852"`
 - channels(davidsmith): `"unstable-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52796
