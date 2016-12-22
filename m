From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 18:15:56 +0000
Message-ID: <21345.c268858319@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268858319
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is misunderstanding of my idea, or I don't fully get how `kdeWrapper` works now. Sorry and please bear with me!

Let's define a KDE package (in some pseudo-typed Nix):
```
type KDEPackage = { targets :: [String], paths :: [Package] }
```

That is, a package (for the purposes of `kdeWrapper`) is two sets: of paths (that is, Nix packages) that we need to link and of targets (that is, names of binaries inside those paths).

To get a wrapped Nix package, we'd define a function:
```
kdeWrapper :: KDEPackage -> Package
```

What I say is that we can define an operation of combining two `KDEPackage`s:
```
mappend :: KDEPackage -> KDEPackage -> KDEPackage
mappend a b = { targets = a.targets ++ b.targets; paths = a.paths ++ b.paths; }
```

Notice that there's no symlinks involved -- we have just made a "package" consisting of merged sets of two packages.

Now, we'd like to allow `Package` result of `kdeWrapper` to be used as `KDEPackage` -- we can do that by means of `passthru`, exposing `targets` and `paths`. At this point we can merge `Package` using the same `mappend`, getting new `KDEPackage`s -- again, no symlinks, we merge initial sets of paths!

Finally let's combine `mappend` and `kdeWrapper` for convenience:

```
kdeWrapper :: [KDEPackage] -> Package
kdeWrapper pkgs =
  let targets = concatMap (p: p.targets) pkgs;
      paths = concatMap (p: p.paths) pkgs;
  in stdenv.mkDerivation {
    ...
    passthru = { inherit targets paths; };
  };
```

Notice that you can pass both manually-constructed `KDEPackage`s (like one defined in `dolphin.nix`) and results of previous `kdeWrapper`s (because of `passthru`) in that list -- all the targets and paths will be combined, and no symlinks are involved!

EDIT: @FRidh talks about the same thing IIUC.
