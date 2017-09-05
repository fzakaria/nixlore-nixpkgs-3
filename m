From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 20:18:24 +0000
Message-ID: <27083.c327291013@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327291013
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> That said, I think that if we switch to "package from the same set first" approach and make `emacsWithPackages` fail when it has two versions of the same package, we might end up with a better overall usability (users will need to do less overrides) than now.
>
> The fix-point construction I described above guarantees a consistent package set, so I don't understand what this would be good for.

That's correct. My point, however, is that the current behavior

> The original problem is that the following installs the stable version of `counsel` as a dependency of `counsel-projectile`:
> ```.nix
> emacsWithPackages (epkgs: (with epkgs.melpaPackages; [ counsel-projectile ]))
> ```
> while this gives the latest unstable version of `counsel`:
> ```.nix
> emacsWithPackages (epkgs: (with epkgs.melpaPackages; [ counsel ]))
> ```

is too much of a surprise for new users of `emacsPackagesNg` set. E.g.
exactly the same issue was reported before: #12962 (I think there was
another not the same, but a similar one, but I couldn't find it within a
couple of minutes).

My point here:

* Its too surprising.

> This ensures that the packages seen by Emacs are a single consistent set.

Except when I override something on a per-package basis by hand without
constructing my own `emacsPackages` set first (as per your example).

My point here:

* It's still easy to break `emacsWithPackages` with misconfiguration if
  we don't check consistency in `emacsWithPackages`.

* The rest of nixpkgs does overriding with overrides. Having a way to do
  it another way can be useful (e.g. "use flags" are very useful,
  despite being rejected from the official nixpkgs). Not properly
  supporting overrides, however, is plain surprising.

I think there should be an option to simply write

    emacsWithPackages (epkgs: [
      (epkgs.melpaPackages.evil-org.override { org = epkgs.elpaPackages.org; })
    ])

(when it doesn't break anything) instead of overriding the whole set.

Btw, we should check the packages were built with the correct emacs
version too. Just in case.

> For example, we could remove the `melpaPackages` etc. sets because they should not be used. (Exception: if you are overriding a package that isn't a dependency.)

I fail to see how that would help with the above points.
