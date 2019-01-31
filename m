From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why does `gcc` from `gcc-wrapper-7.4.0` not accept `-no-pie`? (darwin)
Date: Thu, 31 Jan 2019 17:58:00 +0000
Message-ID: <55006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55006
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gcc` and `g++` do not recognize options such as `-no-pie` or `-stdlib=libc++`, while both GNU GCC and clang ought to recognize them. I don't think I understand how the nix setup makes it so that those options are not recognized... It prevents me from building certain personal packages that expect `g++` to accept those flags.

### Steps to reproduce

```
nix-shell -p gcc
$ gcc -no-pie
gcc: error: unrecognized command line option '-no-pie'
$ gcc -stdlib=libc++
gcc: error: unrecognized command line option '-stdlib=libc++'
```

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(val): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/Users/val/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55006
