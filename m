From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package MirageOS
Date: Tue, 29 Dec 2020 23:08:55 +0000
Message-ID: <23955.c752271348@nixpkgs.nixlore.dev>
In-Reply-To: <23955@nixpkgs.nixlore.dev>
References: <23955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23955#issuecomment-752271348
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To see how far we've come and what challenges we still have to overcome, I tried to build the `stub-resolver` unikernel from [roburio/unikernels](https://github.com/roburio/unikernels) today.

I'm pleased to announce that in terms of MirageOS unikernels for the unix target we are basically already there! We are just missing MirageOS libraries here and there, but the fundamentals are there and work fine. My endeavour lead to #107907, #107914 and #107922.

With the following, frankly trivial `shell.nix` (and the PRs merged into a local nixpkgs) it's a matter of `nix-shell --run "mirage configure && mirage build"`:
```shell.nix
let
  pkgs = import <nixpkgs> {};

  op = pkgs.ocamlPackages;

  baseTools = with op; [
    ocaml dune_2 ocamlbuild findlib
  ];

  baseLibraries = with op; [
    mirage mirage-unix mirage-types mirage-types-lwt mirage-logs
    mirage-crypto-rng-mirage mirage-clock-unix mirage-bootvar-unix tcpip
  ];

  unikernelDeps = with op; [
    dns-resolver dns-server logs
  ];
in

pkgs.mkShell rec {
  buildInputs = baseTools ++ baseLibraries ++ unikernelDeps;
}
```
The predicted turf war between `mirage` and the nix infrastructure is also not happening, as it is pretty well behaved and uses standard ocaml tools like `dune`, `ocamlfind` and `ocamlbuild` which we have already figured out.

Here's a screenshot of `stub-resolver` built on NixOS answering a request on my my machine:

![tmp](https://user-images.githubusercontent.com/3154475/103319640-cb073700-4a32-11eb-851d-d12ff4f24fdc.png)

Next steps for MirageOS in nixpkgs as I see it would be:

* [ ] Package missing mirage libraries
* [ ] Add infrastructure for building MirageOS unikernels (should be as lightly altered `buildDunePackage`) and maybe even deploying it
* [ ] Test and figure out other MirageOS targets like Xen
