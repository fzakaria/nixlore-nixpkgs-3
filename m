From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc.static breaks gcc
Date: Wed, 10 Apr 2019 14:01:27 +0000
Message-ID: <59267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59267
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

having `glibc.static` in buildInputs produces broken binaries if gcc is called without -static
calling the binary results in a segfault:
```
segmentation fault  /nix/store/bdgyzm53lbslwfx4q41n3wni3m63hlij-test
```

### Steps to reproduce

```
{ pkgs }: let

  hello_c = pkgs.writeText "hello.c" ''
    int main() {
      return 0;
    }
  '';

in pkgs.stdenv.mkDerivation {
  name = "test";
  buildInputs = with pkgs; [ glibc.static gcc ];
  phases = [ "buildPhase" ];
  buildPhase = ''
    gcc ${hello_c} -o $out
    $out
  '';
}
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, stockholm/NixOS, 19.04.git.2dbdf0185-dirty@mors/19.03.git.67bc63f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - channels(lass): `""`
 - nixpkgs: `/var/src/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59267
