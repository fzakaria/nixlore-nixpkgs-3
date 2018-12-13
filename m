From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeStaticBinaries doesn't provide a usable gcc
Date: Thu, 13 Dec 2018 19:49:15 +0000
Message-ID: <51958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51958
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`makeStaticBinaries` just appends a `-static` flag to any `cc` invocations.  It doesn't seem to ensure that there is a suitable static libc available, so the compiler in the environment can't actually build executables.

### Steps to reproduce
```shell-session
[twey@uruz:/tmp/static-test]$ echo 'int main() { }' > test.c

[twey@uruz:/tmp/static-test]$ nix-shell \
>  --pure \
>  -E 'with import <nixpkgs> { }; (makeStaticBinaries stdenv).mkDerivation { name = "foo"; src = ./.; }' \
>  --run "gcc test.c"
/nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/ld: cannot find -lc
collect2: error: ld returned 1 exit status
```
## Proposed fix
We can just add a static libc into the build environment, and this seems to be sufficient:
```
makeStaticBinaries' = stdenv:
  makeStaticBinaries (stdenv.override (prev: {
    extraBuildInputs = prev.extraBuildInputs or [] ++ [ stdenv.glibc.static ];
  }));
```
This is an issue rather than a PR primarily because I don't know if there's some reason we're not doing this already.
EDIT: https://github.com/NixOS/nixpkgs/pull/51966

The C++ case is already handled as there is no separation between the static and dynamic libraries in libstdc++ analogous to that between `glibc`/`glibc.static`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51958
