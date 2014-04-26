From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't include the haskell version in haskell packages that are libraries and executables
Date: Sat, 26 Apr 2014 13:49:34 +0000
Message-ID: <2400.c41469167@nixpkgs.nixlore.dev>
In-Reply-To: <2400@nixpkgs.nixlore.dev>
References: <2400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2400#issuecomment-41469167
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell libraries have their compiler version baked into the package
name to make it possible to install multiple variants of a package into
the same profile, i.e. the command

```
nix-env -iA haskellPackages_ghc{6123,704,742,763,782}.text 
```

succeeds. That won't work anymore if we drop the compiler version from
the package name.

Also, we used to have more than one active Haskell compiler, i.e.

```
nix-env -qa '*'
```

showed every package multiple times -- once for each active compiler.
Right now, only packages from GHC 7.6.3 are visible, but there's no
guarantee that this will always stay that way. For example, we might
decide to offer both GHC 7.6.3 and 7.8.2 for a transition period. In
that case, having the compiler version in the package name is vitally
important, too, because without that it would be impossible to install a
particular package variant by name.
