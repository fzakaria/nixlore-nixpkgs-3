From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 17:47:07 +0000
Message-ID: <22668.c279162952@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279162952
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I came up with this:

```nix
  optimizeForThisHost = pkg:
    pkgs.lib.overrideDerivation pkg (old: {
      buildPhase = ''
        makeFlagsArray=(CFLAGS="$CFLAGS -fPIC -O3 -march=native")
      '';
    });
```

but it overrides the CFLAGS and removes the old ones (despite I use `$CFLAGS` in there).
Using `overrideAttrs` did not work:

```nix
  optimizeForThisHost = pkg:
    pkg.overrideAttrs (old: {
      makeFlags = ''${old.makeFlags} CFLAGS="$CFLAGS -fPIC -O3 -march=native'';
    });
```

results in `error: attribute ‘makeFlags’ missing`.
