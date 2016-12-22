From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 21:50:21 +0000
Message-ID: <21345.c268898323@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268898323
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I still feel that there is some misunderstanding. My idea is to _allow_ `Package` (Nix derivation) to pose as `KDEPackage` (attribute set with `targets` and `paths`) via `passthru`. Let's name it something else, `InstallableKDEPackage` -- a `Package` that also contains `targets` and `paths` attributes taken _directly_ from converted `KDEPackage`. Now, we have a way to "lift" `KDEPackage` (a mere attribute set) to `InstallableKDEPackage` (Nix derivation with passed through `targets` and `paths` from the original `KDEPackage`):

```
lift :: KDEPackage -> InstallableKDEPackage
lift attrs = stdenv.mkDerivation {
  ...
  passthru = attrs;
}
```

AKA `kdeWrapper`. Notice again that this resulting `InstallableKDEPackage` would have the _same_ `targets` and `paths` copied from original `KDEPackage`!

Now we have a semigroup:

```
mappend :: InstallableKDEPackage -> InstallableKDEPackage -> InstallableKDEPackage
mappend pkg1 pkg2 = lift { paths = pkg1.paths ++ pkg2.paths; targets = pkg1.targets + pkg2.targets; }
```

I should have introduced `InstallableKDEPackage` in the first post but I was afraid it'd complicate the whole idea. Now I see that I shouldn't leave the types out when describing ~_^.

Now, Nix is not really static-typed so we can combine `lift` with `mconcat` and get the resulting `kdeWrapper` example of which I've posted above.

EDIT: I'm trying to implement this, or at least an example to show the idea or (if I fail) understand why it won't work.
