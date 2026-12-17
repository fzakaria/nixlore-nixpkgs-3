From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix build
Date: Thu, 17 Dec 2026 07:45:26 +0000
Message-ID: <603137.c7799018645@nixpkgs.nixlore.dev>
In-Reply-To: <603137@nixpkgs.nixlore.dev>
References: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137#issuecomment-7799018645
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp, are you suggesting that we change the signature of `makeInitrdNG` from:
```
attrs (callPackage inputs + knobs such as `symlinks`) -> initrd derivation
```
to
```
attrs (callPackage inputs) -> attrs (knobs such as `symlinks`, with `makeOverridable`) -> initrd derivation
```
Wouldn't that shadow the `override` we currently get from the use of `callPackage` to define `makeInitrdNG`? This one:
```console
$ nix repl --file '<nixpkgs>'
...
nix-repl> (pkgs.nixos { imports = [ <nixpkgs/nixos/modules/installer/netboot/netboot-minimal.nix> ]; system.stateVersion = lib.trivial.release; }).config.syste{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /nix/store/wvfc4y84wkc5bmmmrlnizv4lxsfawkzw-source/lib/customisation.nix:157:21»;
}
```
Not saying I prefer what I've already done here, I just want to make sure I understand your suggestion before implementing it.
