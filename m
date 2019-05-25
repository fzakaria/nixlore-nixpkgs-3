From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to `unbreak` haskellPackages.ip ?
Date: Sat, 25 May 2019 16:42:53 +0000
Message-ID: <62043.c495931965@nixpkgs.nixlore.dev>
In-Reply-To: <62043@nixpkgs.nixlore.dev>
References: <62043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62043#issuecomment-495931965
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip. I am trying and it is still downloading packages.
Meanwhile, I've added a maintainers/scripts/update-hackage script at https://github.com/teto/nixpkgs/blob/nixos-unstable/maintainers/scripts/update-hackage so as to avoid cloning cabal2nix to update hackage-packages.nix.

I've been doing some tests in a nix-shell but hackage2nix seems to dislike  some changes I've made for an upcoming PR
```
  meta = with stdenv.lib; {
    platforms = platforms.linux;
    requiredKernelConfig = [ (kernel.isEnabled "OPENVSWITCH") ];  # this line disturbs hackage2nix
    description = "A multilayer virtual switch";
```
as it fails with 
```
error: value is a list while a set was expected, at /home/teto/nixpkgs/pkgs/os-specific/linux/openvswitch/default.nix:62:31
hackage2nix: user error (Error in $: Failed reading: not a valid json value)
```
(run via `NIX_PATH="nixpkgs-overlays=/var/empty:$NIX_PATH" hackage2nix  --nixpkgs=$HOME/nixpkgs`)
