From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "attribute `opam' missing" in configuration.nix
Date: Sat, 15 Feb 2014 20:40:11 +0000
Message-ID: <1749.c35167099@nixpkgs.nixlore.dev>
In-Reply-To: <1749@nixpkgs.nixlore.dev>
References: <1749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1749#issuecomment-35167099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, don't really know....

The `nixos` prefix seems to come when nix-env reads nix expressions from the channel:

```
$ nix-env -qaP | grep opam
nixos.pkgs.ocamlPackages.opam_1_0_0                                            opam-1.0.0
nixos.pkgs.ocamlPackages.opam                                                  opam-1.1.0
```

When nix-env reads expressions from a given path there is no prefix:

```
$ nix-env -qaP -f ./path/to/nixpkgs | grep opam
ocamlPackages.opam_1_0_0                                            opam-1.0.0
ocamlPackages.opam                                                  opam-1.1.0
```

And the configuration.nix file gets `pkgs` as an argument, there is no `nixos` there as far as I can see.
