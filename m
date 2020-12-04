From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages are not overridable when used in a module
Date: Fri, 04 Dec 2020 12:27:52 +0000
Message-ID: <38345.c738757459@nixpkgs.nixlore.dev>
In-Reply-To: <38345@nixpkgs.nixlore.dev>
References: <38345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38345#issuecomment-738757459
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an old issue, but I ran into the same thing. The problem is that `linuxPackages` is computed as a fixed point, which has the ability to "undo" any overrides via the `__unfix__` attribute, and this is happening somewhere in the config. E.g.,
```
$ nix repl '<nixpkgs>'
Welcome to Nix version 2.3.9. Type :? for help.

Loading '<nixpkgs>'...
Added 12435 variables.

nix-repl> (linuxPackages // { foo = 1; }).foo
1

nix-repl> (lib.fix (linuxPackages // { foo = 1; }).__unfix__).foo
error: attribute 'foo' missing, at (string):1:1
```
The correct way to override is to use `extend`:
```
nix-repl> (linuxPackages.extend (self: super: { foo = 1; })).foo
1

nix-repl> (lib.fix (linuxPackages.extend (self: super: { foo = 1; })).__unfix__).foo
1
```
I added a [section in the wiki](https://nixos.wiki/wiki/Linux_kernel#Overriding_kernel_packages) to document this.
