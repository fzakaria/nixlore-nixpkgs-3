From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Wed, 27 Jan 2016 15:23:08 +0000
Message-ID: <4855.c175686659@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-175686659
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 regarding fixing the overrideDerivation behaviour.  Just finished running into this adding _libibverb_ as a dependency to _openmpi_ to get infiniband support.

``` nix
openmpi.overrideDerivation (oldattrs: {
  buildInputs = oldattrs.buildInputs ++ [ libibverbs ];
} )
```

gave a derivation with buildInputs set to the extra _libibverbs_

```
Derive(
  ...
, [ ("buildInputs", "/home/nixbld/store/3ygnx9458la0m22m7250j2qwkrsgzbxp-libibverbs-1.1.8")
    ...
  , ("nativeBuildInputs", "/home/nixbld/store/ww3a97ggvdck01kjmlffj3wb27gg7xqr-gfortran-wrapper-4.9.3")
  ...
  ]
)
```

while directly modifying `buildInputs` in the _openmpi/default.nix_ file gave a derivation with nativeBuildInputs set with the extra _libibverbs_.

```
Derive(
  ...
, [ ("buildInputs", "")
    ...
  , ("nativeBuildInputs", "/home/nixbld/store/ww3a97ggvdck01kjmlffj3wb27gg7xqr-gfortran-wrapper-4.9.3 /home/nixbld/store/3ygnx9458la0m22m7250j2qwkrsgzbxp-libibverbs-1.1.8")
   ...
  ]
)
```
