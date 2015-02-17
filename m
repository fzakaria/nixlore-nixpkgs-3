From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Static linking haskell binaries?
Date: Tue, 17 Feb 2015 16:45:16 +0000
Message-ID: <6399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6399
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With:
``` nix
haskellPackages.override {
  extension = self: super: {
    cabal = super.cabal.override {
      enableSharedExecutables = false;
      enableSharedExecutables = false;
    };
  };
}
```
, building the `optparse-applicative` package fails with:

> Loading package transformers-compat-0.3.3 ... <command line>: can't load .so/.DLL for: libHStransformers-compat-0.3.3.so (libHStransformers-compat-0.3.3.so: cannot open shared object file: No such file or directory)

How am I meant to do this?

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6399
