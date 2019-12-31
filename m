From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/haskell: Added quickjump option to the haskell mkDerivation
Date: Tue, 31 Dec 2019 11:26:39 +0000
Message-ID: <75942.c569913731@nixpkgs.nixlore.dev>
In-Reply-To: <75942@nixpkgs.nixlore.dev>
References: <75942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75942#issuecomment-569913731
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mgttlinger Thanks! 

Using this PR, I built the docs for `conduit`, and the `doc-index.json` file  (which I believe is created with the `--quickjump` option) was created as expected:

```console
$ nix-build -A haskellPackages.conduit.doc
/nix/store/p6jlyqnxshc85z1d6a8vgkil3aw3my2a-conduit-1.3.1.2-doc
$ find /nix/store/p6jlyqnxshc85z1d6a8vgkil3aw3my2a-conduit-1.3.1.2-doc/ -name doc-index.json
/nix/store/p6jlyqnxshc85z1d6a8vgkil3aw3my2a-conduit-1.3.1.2-doc/share/doc/conduit-1.3.1.2/html/doc-index.json
```

I then tried building `dlist` with ghc-8.4.4 and it appears to not have the `doc-index.json` file:

```console
$ nix-build -A haskell.packages.ghc844.dlist.doc
/nix/store/djihj1a0aimi79ahnlwny02rww6vf3d6-dlist-0.8.0.7-doc
$ find /nix/store/djihj1a0aimi79ahnlwny02rww6vf3d6-dlist-0.8.0.7-doc -iname doc-index.json
$ # no results
```

------------------------------------------------------------------

@peti I think this should be good to merge in, but you might want to just cherry-pick the three relevant commits:

- a6ec12d 
- b14b358 
- 0533844
