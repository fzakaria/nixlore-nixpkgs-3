From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom editor's Git integration not working
Date: Thu, 24 Aug 2017 07:03:04 +0000
Message-ID: <28436.c324551601@nixpkgs.nixlore.dev>
In-Reply-To: <28436@nixpkgs.nixlore.dev>
References: <28436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28436#issuecomment-324551601
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again and thanks for all the help!

I'm a little bit embarrassed to ask, but after two days of trying I still can't figure how to install this patched version of Atom using `nix-env`.

I have a clone of `NixOS/nixpkgs` at `$HOME/Projects/nixpkgs`. Current `master` contains the patch. If I start `nix-shell` as explained by @disassembler it works - I have an editor with working Git integration:

```sh
nix-shell -I nixpkgs=$HOME/Projects/nixpkgs  --packages atom
atom . # works!
```

but if I try to install it in my standard env it apparently installs the un-patched version:

```sh
nix-env --uninstall atom
nix-collect-garbage --delete-old 
# Deletes a lot of things from /nix/store - without it it wouldn't rebuild
nix-env -I nixpkgs=$HOME/Projects/nixpkgs  --install atom 
# Downloads and builds a lot of stuff, but then...
atom . # ...starts Atom v. 1.19.2, but affected by this issue (un-patched?) 
```

I have also tried variant with `--attr nixpkgs.atom`. Then it compiles and installs version 1.18 (I don't understand where is it coming from).

How can I install the version from my cloned repository and - perhaps more importantly - troubleshoot this kind of issues? Is there a way to print a path to expression used by `nix-env`? Or the expression itself?
