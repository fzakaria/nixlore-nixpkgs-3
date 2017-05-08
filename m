From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Mon, 08 May 2017 15:06:13 +0000
Message-ID: <21906.c299893394@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-299893394
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usage for the first variant is harder to capture, `\.override {` is used ~660 times, most usage is for changing some params, but can't be further narrowed down for changing the version of a package.

The latter, `= old\.` 40 times, mostly in `development/r-modules/default.nix`, but are mostly for changing params than changing a module version, e.g.
```
BayesXsrc = old.BayesXsrc.overrideDerivation (attrs: {
      patches = [ ./patches/BayesXsrc.patch ];
    });
```

> Although the second variant is probably better if you need a "transitive" override, where all the other packages taken from `nodePackages` by `fetchBower` use the new `bower2nix` as well.

Did you mean here is no way to ensure this with the first variant? It is counterintuitive, given that bower2nix is specified at `all-packages.nix`. I have gone through the ~40 ag result, none is "transitive" override.

e: s/grep/ag/
