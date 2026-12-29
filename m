From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch-mlir: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 20:59:50 +0000
Message-ID: <608658.r6551336426@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658#pullrequestreview-6551336426
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229205950.4E5eDFqsG_2uwyLpIjVMZy0ALA0Nz5Qp3LeA2YpbG2k@z>

Approved.

```
nix-repl> torch-mlir
«derivation /nix/store/zn8bqgkbx1bx0h40dfrcas6jb2avr64i-python3.14-torch-mlir-0-unstable-2026-12-28.drv»

nix-repl> python3Packages.torch-mlir
«derivation /nix/store/zn8bqgkbx1bx0h40dfrcas6jb2avr64i-python3.14-torch-mlir-0-unstable-2026-12-28.drv»

nix-repl> python315Packages.torch-mlir
error:
       … while evaluating the attribute 'drvPath'
         at /home/pbsds/.cache/nixpkgs-review/pr-608658-1/nixpkgs/lib/customisation.nix:420:11:
          419|         // {
          420|           drvPath =
             |           ^
          421|             assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'python3.15-jedi-0.20.1' in /home/pbsds/.cache/nixpkgs-review/pr-608658-1/nixpkgs/pkgs/development/python-modules/jedi/default.nix:63 because it has problems:
       - unsupportedPython (kind "broken"): jedi-0.20.1 not supported for interpreter python3.15

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             jedi.unsupportedPython = "warn"; # or "ignore"
           };
         }
```

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
