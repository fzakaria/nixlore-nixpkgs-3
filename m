From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Really obscure rust crash when compiling seemingly innocent library
Date: Fri, 14 Jul 2017 00:50:29 +0000
Message-ID: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, when I was trying to package a rust library, I noticed that an innocent program would crash the compiler with the following message:
```
error: failed to build archive: bad archive: truncated or malformed archive (offset to next archive member past the end of the archive after member std-23c7ab017b56c6b0.0.bytecode.deflate)
```
I'm filing the issue under nixpkgs because it doesn't seem to happen in the upstream version of `rustc`, so something about how we do things is either triggering an obscure bug in rustc (that doesn't normally get triggered) or we've caused it to break in some other way.

This is the fruit of my minimization:
```nix
with import <nixpkgs> {};

let
  src = writeText "repro.rs" ''
    pub extern fn test() {}
  '';
# If you s/dylib/cdylib/, it works fine
in runCommand "repro" {} ''
  mkdir -p $out
  ${rustc}/bin/rustc --crate-type dylib ${src} --out-dir $out
''
```
I'm aware that `dylib` isn't really intended as a user-facing feature, but apparently `cdylib` isn't quite there yet and is breaking things for at least one downstream package that still uses `dylib`. Also, if that library were really corrupted, wouldn't `cdylib` fail as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27370
