From: "arkrost" <arkrost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference with install nixpkgs.xxx and nixpkgs.haskellPackages.xxx
Date: Mon, 18 May 2020 10:36:12 +0000
Message-ID: <88042.c630096899@nixpkgs.nixlore.dev>
In-Reply-To: <88042@nixpkgs.nixlore.dev>
References: <88042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88042#issuecomment-630096899
X-GitHub-Login: arkrost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the right way to install `haskellPackages` is use the one in `nixpkgs`? I am confused because "haskell.section.md" suggests to use the attribute path `haskellPackages`...

And if I'd like to install `ghcide` I should use an overlay to install only static executables like
```
    ghcide = super.haskell.lib.justStaticExecutables self.haskellPackages.ghcide;
```
Is it right?

Also can you please elaborate the trick with `enableSeparateBinOutput`. It seems that it solves a conflict by creating, for example in overlay

```
  conflict = {
    inherit (self.haskellPackages)
      hlint
      cabal2spec
    ;
  };

  fine = {
    hlint = super.haskell.lib.enableSeparateBinOutput self.haskellPackages.hlint;
    cabal2spec = super.haskell.lib.enableSeparateBinOutput self.haskellPackages.cabal2spec;
  };
```

results:
```
arost /nix/store > nix-env -iA nixpkgs.conflict.hlint nixpkgs.conflict.cabal2spec 
replacing old 'cabal2spec-2.6'
replacing old 'hlint-3.1.1'
installing 'hlint-3.1.1'
installing 'cabal2spec-2.6'
building '/nix/store/qad5wg4x73xq88zwvnk9hsvik0c6qhhm-user-environment.drv'...
error: packages '/nix/store/jzl40i82p909shx5wimz4fcakv8p2cvc-cabal2spec-2.6/lib/links/libgmpxx.4.dylib' and '/nix/store/bgp49zlcahfx7ss1h64yfhyp52yzq8zj-hlint-3.1.1/lib/links/libgmpxx.4.dylib' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/qad5wg4x73xq88zwvnk9hsvik0c6qhhm-user-environment.drv' failed with exit code 1
error: build of '/nix/store/qad5wg4x73xq88zwvnk9hsvik0c6qhhm-user-environment.drv' failed


arost /nix/store > nix-env -iA nixpkgs.fine.hlint nixpkgs.fine.cabal2spec 
replacing old 'cabal2spec-2.6'
replacing old 'hlint-3.1.1'
installing 'hlint-3.1.1'
installing 'cabal2spec-2.6'
building '/nix/store/w9hvvv6k86hx9hflsc69vbabrkj67lps-user-environment.drv'...
created 243 symlinks in user environment
```

So what should I use `justStaticExecutables` or `enableSeparateBinOutput`?
