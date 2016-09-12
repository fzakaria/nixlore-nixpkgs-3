From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Debug symbols not available despite following manual
Date: Mon, 12 Sep 2016 14:44:42 +0000
Message-ID: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I read https://nixos.org/nixos/manual/options.html#opt-environment.enableDebugInfo and added this to my /etc/nixos/configuration.nix and rebuilt my system, which took way over 6 hours:
```
  environment.enableDebugInfo = true;

  nixpkgs.config.packageOverrides = pkgs: {
    libffi = pkgs.stdenv.lib.overrideDerivation pkgs.libffi (attrs: {
      outputs = attrs.outputs or ["out"] ++ ["debug"];
      buildInputs = attrs.buildInputs ++ [<nixpkgs/pkgs/build-support/setup-hooks/separate-debug-info.sh>];
    });
  };
```
…only to discover that there’s still no debug symbols for libffi:
```
(gdb) info sharedlibrary 
From                To                  Syms Read   Shared Object Library
[…]
0x00007ffff4a95b00  0x00007ffff4a9a3bc  Yes (*)     /nix/store/m49w1acl7z0pbcgqcg57xr0iz6dnbp3y-libffi-3.2.1/lib/../lib64/libffi.so.6
(*): Shared library is missing debugging information.
[…]
```
What did I do wrong here?
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09.git.e446b9f (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.3
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.09pre90254.6b20d5b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18538
