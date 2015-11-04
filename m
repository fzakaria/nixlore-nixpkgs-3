From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackages should know its package set
Date: Wed, 04 Nov 2015 09:14:50 +0000
Message-ID: <10819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10819
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `emacsWithPackages` function expects as an argument the list of packages to include in the environment. Now, this means that both `emacsWithPackages` and the Emacs package set used to construct its argument refers to an Emacs binary, but they don't necessarily refer to the same. This can have weird effects, i.e. suppose that I'd like to have an environment with the Emacs variant that doesn't depend on X11:

```
(emacsWithPackages.override { emacs = emacs24-nox; }) [ ??? ];
```

Obviously, I'd like to pass a list of packages from a package set that''s build with `emacs24-nox`, too, but such a package set doesn't exist and there's no easy way for me to create one. `emacsPackagesGen` is a recursive function, so I cannot call it in place without a `let` binding, which is very inconvenient. Furthermore, what happens when I accidentally pass packages to the function above that are, say, compiled with Emacs 23.x? IMHO, the interface shouldn't require its users to deal with that kind of mess.

I would suggest that `emacsWithPackages` becomes a function that lives inside of the Emacs package set and that takes as an argument a function that maps from an Emacs package set (the one `emacsWithPackages` lives in)  to a list of packages.  With that API, I could simply write

```
(emacsWithPackages.override { emacs = emacs24-nox; }) (ps: [ ps.bbdb ];
```

and get the expected result without any fuss.

Cc: @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10819
