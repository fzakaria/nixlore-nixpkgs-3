From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell/with-packages-wrapper.nix: install "doc" outputs
Date: Sat, 04 Jan 2020 01:31:56 +0000
Message-ID: <76842.c570745202@nixpkgs.nixlore.dev>
In-Reply-To: <76842@nixpkgs.nixlore.dev>
References: <76842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76842#issuecomment-570745202
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Could you show me how to test that this actually fixes the problem with hoogle?

My idea was to run a command like the following on the current `master`:

```console
$ nix-build -E 'with import ./. {}; haskellPackages.ghcWithPackages (p: [p.conduit])'
/nix/store/48grjcgskic4iij38sgdfx4f4q7r0hlr-ghc-8.6.5-with-packages
```

This works, as expected.  In the `/nix/store/48grjcgskic4iij38sgdfx4f4q7r0hlr-ghc-8.6.5-with-packages` directory, there is no `share/doc` directory (as expected?).

I then checked out this PR and tried to run the same command, but I got an error:

```console
$ hub checkout https://github.com/NixOS/nixpkgs/pull/76842
$ nix-build -E 'with import ./. {}; haskellPackages.ghcWithPackages (p: [p.conduit])'
these derivations will be built:
  /nix/store/chk26hff7nhhzjyjj5fk80xm3rw3v597-ghc-8.6.3-with-packages.drv
building '/nix/store/chk26hff7nhhzjyjj5fk80xm3rw3v597-ghc-8.6.3-with-packages.drv'...
created 131 symlinks in user environment
rm: cannot remove '/nix/store/0s4vjgsz437aqmpyxxr5zqdcdcdih57j-ghc-8.6.3-with-packages/bin/ghc': Permission denied
builder for '/nix/store/chk26hff7nhhzjyjj5fk80xm3rw3v597-ghc-8.6.3-with-packages.drv' failed with exit code 1
error: build of '/nix/store/chk26hff7nhhzjyjj5fk80xm3rw3v597-ghc-8.6.3-with-packages.drv' failed
```

I don't understand two things:

1. Why is this trying to use ghc-8.6.3 (and not the latest version of ghc, 8.6.5)?  Is this PR branched off of an old version of nixpkgs?  Could you rebase it on top of the current master?
2. It is probably bad that this is failing, right?
