From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "attribute `opam' missing" in configuration.nix
Date: Sat, 15 Feb 2014 15:07:03 +0000
Message-ID: <1749.c35158183@nixpkgs.nixlore.dev>
In-Reply-To: <1749@nixpkgs.nixlore.dev>
References: <1749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1749#issuecomment-35158183
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try

```
$ nix-env -qaP opam
nixos.pkgs.ocamlPackages.opam_1_0_0  opam-1.0.0
nixos.pkgs.ocamlPackages.opam        opam-1.1.0
```

The `-P` prints the attribute path of the derivation (package). Above you see what you need to put into environment.systemPackages: `pkgs.ocamlPackages.opam` (the nixos prefix isn't needed).
