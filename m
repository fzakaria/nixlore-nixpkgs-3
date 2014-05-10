From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-instantiate does not apply --arg
Date: Sat, 10 May 2014 20:30:03 +0000
Message-ID: <2603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2603
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-instantiate` does not apply arguments when used with `--eval`:
```
$ nix-instantiate --arg 'pkgs' '(import <nixpkgs> {}).pkgs' --eval  test.nix
<LAMBDA>

$ nix-instantiate --arg 'pkgs' '(import <nixpkgs> {}).pkgs' --eval --xml test.nix
<?xml version='1.0' encoding='utf-8'?>
<expr>
  <function column="1" line="1" path="/Users/charlesstrahan/src/cstrahan.github.com/test.nix">
    <attrspat>
      <attr name="pkgs" />
    </attrspat>
  </function>
</expr>
```
Where test.nix is:
```
{ pkgs ? (import <nixpkgs> {}).pkgs }:

pkgs.writeTextFile {
  name = "test-file";
  text = ''
    Look! I'm a simple text file.
  '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2603
