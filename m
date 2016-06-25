From: "robgssp" <robgssp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC wrapper fails inside FHSUserEnv
Date: Sat, 25 Jun 2016 06:19:52 +0000
Message-ID: <16487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16487
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `buildFHSUserEnv` is used to make an environment with gcc, the contained gcc doesn't work.
### Steps to reproduce
```
$ nix-shell --pure -E 'with import <nixpkgs> {}; (buildFHSUserEnv { name = "test1"; multiPkgs = pkgs: [ pkgs.gcc ]; }).env'
$$ echo 'int main() { return 0; }' > true.c
$$ gcc true.c -o true
/nix/store/kqy04h4bifynyvvd12r389zhrnkczjs8-binutils-2.26/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/kqy04h4bifynyvvd12r389zhrnkczjs8-binutils-2.26/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
$$
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre84674.fbde3a7 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16487
