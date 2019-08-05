From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 05 Aug 2019 17:20:31 +0000
Message-ID: <43795.c518322315@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-518322315
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply. I'm on the same git commit. `git status` is clean and `git submodule update --init --recursive` does nothing.

I'm not sure I totally understand what's the meaning of `.drv`, besides the fact that it's a short for _derivation_. So what perplexes me is the fact that `nix-env` with `--dry-run` seems to be doing something else on your machine and on mine:

Watch this:

On my machine:

```
$  NIX_PATH=nixpkgs=nixpkgs nix-env --dry-run --file survey/default.nix -iA haskellPackages.pandoc 2>&1 | grep pandoc
installing 'pandoc-2.7.2'
  /nix/store/c2s1cxanlvx6f6fd5cbgxcywcgr704c7-pandoc-types-1.17.5.4.drv
  /nix/store/sn6aarcyap8kn5wbrh4ffdqrvr1p7q46-pandoc-2.7.2.drv
  /nix/store/ic3pdml7ycq1678jnabnsgmk4x9wh7bg-pandoc-types-1.17.5.4.tar.gz
  /nix/store/v0jgdaa2fabx8ii76fvw1zlxa99mjbnq-pandoc-types-1.17.5.4-r1.cabal
```

And on your machine, this command will print somehow `/nix/store/ivl4560iqpcz7xk0ih6f33shs8ygdmwq-pandoc-2.7.2`.

Why does mine end with a `.drv` and yours doesn't?

Perhaps would it be worth it to share my `$NIX_PATH`? it's value is:

```
/home/doron/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```

Perhaps is there something wrong with it? What's the output of your `nix-channel --list`? Mine is:

```
nixpkgs https://nixos.org/channels/nixos-unstable
```
