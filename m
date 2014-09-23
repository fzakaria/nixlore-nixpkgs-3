From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex loads very slowly when dynamically linked
Date: Tue, 23 Sep 2014 17:39:10 +0000
Message-ID: <4239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-annex has a lot of Haskell dependencies, which makes it really slow to load up when it's dynamically linked.

It takes over 3 seconds to start on my machine, even for just a simple "git-annex version". This constant delay makes git-annex very painful to use in the terminal. Both the official build and a simple static version of the Nix build load nearly instantly.

I put the following override in my config.nix:

```
cabalStatic = haskellPackages.cabal.override {
  enableStaticLibraries   = true;
  enableSharedLibraries   = false;
  enableSharedExecutables = false;
};

gitAnnexStatic = haskellPackages.gitAnnex.override {
  cabal = cabalStatic;
};
```

That builds and runs correctly, so git-annex should probably be static by default. I assume this also affects all other Haskell tools, but git-annex is the only big one I use.

(I'm still completely new to Nix (and Haskell), so I have no idea how to further test or profile this. Is there a reason Haskell tools, in particular the ones with giant dependencies, are dynamically linked?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4239
