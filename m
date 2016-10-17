From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Was exercism dropped from nixpkgs?
Date: Mon, 17 Oct 2016 15:51:41 +0000
Message-ID: <19597.c254248341@nixpkgs.nixlore.dev>
In-Reply-To: <19597@nixpkgs.nixlore.dev>
References: <19597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19597#issuecomment-254248341
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The distinction between this particular package and most `goPackages` or `pythonPackages` is that this is providing an executable and not a library. It is a final-user package, not a development package.  It was probably a mistake from the beginning not to expose it in `top-level`.

Now, it is true that lots of packages providing executable utilities for developers (and not libraries) are hidden inside such attribute sets as well. Drawing an example from what I know, `ocamlPackages.utop` is in such case. `ocamlPackages.findlib` as well, but at least if I type

```
$ ocamlfind
The program ‘ocamlfind’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.ocamlPackages.findlib
```

the response tells me what its location is. Whereas, if I type

```
$ utop
utop: command not found
```

the response is unhelpful.

But at least I can find it with http://nixos.org/nixos/packages.html. Whereas in the case of the Emacs mode Proof-General, I don't even find it there or with `nix-env -qaP | grep proof`.

I do not understand these distinctions. But I know that I have digressed.

Coming back to the original problem, if you restore the package, note that the latest version is now v2.3: https://github.com/exercism/cli/releases
