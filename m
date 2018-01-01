From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell fails on cmake & meson on macOS when using shipped bash
Date: Mon, 01 Jan 2018 12:28:13 +0000
Message-ID: <33272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33272
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On macOS `nix-shell` fails  when invoked from a directory with a Nix expression for a derivation with either meson or cmake as a build input. The error messages are:
```
bash: /nix/store/j3yfhwcz55i0yb8g5bnp40py9dzy9rf5-cmake-3.9.6/nix-support/setup-hook: line 62: conditional binary operator expected
```
and
```
bash: /nix/store/3qccwbqvrx6icnv7wrw6n4cpj112avqk-meson-0.44.0/nix-support/setup-hook: line 16: conditional binary operator expected
```
Both lines contain the same test
```
$ sed -n '62p' /nix/store/j3yfhwcz55i0yb8g5bnp40py9dzy9rf5-cmake-3.9.6/nix-support/setup-hook
    if ! [[ -v enableParallelBuilding ]]; then
$ sed -n '16p' /nix/store/3qccwbqvrx6icnv7wrw6n4cpj112avqk-meson-0.44.0/nix-support/setup-hook
    if ! [[ -v enableParallelBuilding ]]; then
```
macOS ships with bash 3.2 which does not support the `-v` primary in conditional expressions. The issue is fixed by switching to more recent version of bash, e.g. by invoking `nix-shell -i bash`.

### Steps to reproduce

1. Make sure macOS's default `bash` is first on the PATH
2. Create a Nix expression for a derivation that lists meson or cmake as a build input, e.g.
```
with import <nixpkgs> {} ;
stdenv.mkDerivation rec { 
    src = ./.;
    name = "reproduce-${version}";
    version = "0.0.1";
    buildInputs = [ meson ];
}
```
3. Invoke `nix-shell` on the expression

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.0.0, macOS 10.13`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jeroen): `""`
 - channels(root): `"nixpkgs-18.03pre123861.70faf4f5a22"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33272
