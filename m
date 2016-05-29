From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add python.withPackages function
Date: Sun, 29 May 2016 12:52:25 +0000
Message-ID: <15801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15801
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Haskell there is a `ghc.withPackages` function, that builds a ghc derivation that knows about specific packages. I suggest that we add a similar function to python, which could be used like this:
```
with (import <nixpkgs> {}); python3.withPackages (ps: [ps.dbus ps.pygobject3 ...])
```
This has multiple benefits: first, it is easier than the `buildEnv` version (in my personal opinion. For example, in the buildEnv version, I have to remember that the attribute to override is called `extraLibs` and it also is not as obvious as a simple function IMO). The second advantage is that it's similar to the Haskell packaging, so users that use both Haskell and Python don't have to remember two ways to do the same thing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15801
