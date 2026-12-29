From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch-mlir: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 21:32:45 +0000
Message-ID: <608658.c8200559229@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658#issuecomment-8200559229
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-repl> torch-mlir
> «derivation /nix/store/zn8bqgkbx1bx0h40dfrcas6jb2avr64i-python3.14-torch-mlir-0-unstable-2026-12-28.drv»
> 
> nix-repl> python3Packages.torch-mlir
> «derivation /nix/store/zn8bqgkbx1bx0h40dfrcas6jb2avr64i-python3.14-torch-mlir-0-unstable-2026-12-28.drv»
> 
> nix-repl> python315Packages.torch-mlir
> error:
>        … while evaluating the attribute 'drvPath'
>          at /home/pbsds/.cache/nixpkgs-review/pr-608658-1/nixpkgs/lib/customisation.nix:420:11:
>           419|         // {
>           420|           drvPath =
>              |           ^
>           421|             assert condition;
> 
>        … while calling the 'derivationStrict' builtin
>          at «nix-internal»/derivation-internal.nix:37:12:
>            36|
>            37|   strict = derivationStrict drvAttrs;
>              |            ^
>            38|
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: Refusing to evaluate package 'python3.15-jedi-0.20.1' in /home/pbsds/.cache/nixpkgs-review/pr-608658-1/nixpkgs/pkgs/development/python-modules/jedi/default.nix:63 because it has problems:
>        - unsupportedPython (kind "broken"): jedi-0.20.1 not supported for interpreter python3.15
> 
>        See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
>        To allow evaluation regardless, use:
>        - Nixpkgs import: import nixpkgs { config = <below code>; }
>        - NixOS: nixpkgs.config = <below code>;
>        - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix
> 
>          {
>            problems.handlers = {
>              jedi.unsupportedPython = "warn"; # or "ignore"
>            };
>          }
> ```
It seems the fix is already in: https://github.com/NixOS/nixpkgs/pull/602600. But my branch comes from master, so it does not have that patch. Also, jedi is very deep in the dependency tree of `torch-mlir`, so it is hard to fix it directly, I think.

`nix why-depends --derivation --all -f . torch-mlir python3Packages.jedi`

> /nix/store/zn8bqgkbx1bx0h40dfrcas6jb2avr64i-python3.14-torch-mlir-0-unstable-2>
> ├───/nix/store/kr36wllyvd5qpsbm250h7vwhwpg185dm-python3.14-nanobind-2.13.0.drv
> │   └───/nix/store/2zanw2v2h2bgl415b2sjyvlnl0p52n0x-python3.14-scikit-build-co>
> │       └───/nix/store/ajdwkzv1fzi2mplvp8zaypgsqh2iy5zw-python3.14-pytest-subp>
> │           └───/nix/store/6nrqg7lip8wmm5ivjfdxph09x8yg4064-python3.14-anyio-4>
> │               └───/nix/store/rrqgiyr3g3bi0qv7jksxqw9p0s2vhknq-python3.14-tri>
> │                   └───/nix/store/hqyilpa6v2149qcakqbjbv7xvyb3k238-python3.14>
> ├───/nix/store/mv3k71hmhdxmnkggv4yhk14p225ikbrr-python3.14-ml-dtypes-0.7.0.drv
> │   └───/nix/store/2zanw2v2h2bgl415b2sjyvlnl0p52n0x-python3.14-scikit-build-co>
> └───/nix/store/2rb6zyr1xd6hcs5pbcmjfayi8jfvfzsp-torch-mlir-llvm-0-unstable-202>
>     └───/nix/store/kr36wllyvd5qpsbm250h7vwhwpg185dm-python3.14-nanobind-2.13.0>
