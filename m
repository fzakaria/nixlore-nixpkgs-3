From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Mon, 04 Jan 2016 20:37:44 +0000
Message-ID: <12141.c168799921@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-168799921
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An another issue. For some reason I'm not able to override propagated build inputs for a Python package. My use-case is adding extra run-time dependencies for zc_buildout_nix so that it can use those instead of installing new packages (zc_buildout_nix is patched version of buildout so that it prefers existing local packages).

For example,

```
pythonPackages.zc_buildout_nix.overrideDerivation(args: {                  
  propagatedBuildInputs = [ pythonPackages.pyramid ];
})
```

would not add pyramid-packages into scripts generated from zc_buildout_nix, but adding that propagatedBuildInputs directly into the expression (pkgs/development/python-modules/buildout-nix/default.nix) would work.

@cillianderoiste Would you be able to reproduce this? You have been using buildout-nix.
