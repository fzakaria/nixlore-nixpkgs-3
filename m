From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: biber isn't packaged in texlive (-new)
Date: Sun, 04 Sep 2016 23:52:29 +0000
Message-ID: <10926.c244635774@nixpkgs.nixlore.dev>
In-Reply-To: <10926@nixpkgs.nixlore.dev>
References: <10926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10926#issuecomment-244635774
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it looks like Biber was updated to work with that PR
https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-229350134

If anyone is having the same issue, this package override worked for me:

```
biber = pkgs.biber.overrideDerivation (
  oldAttrs: rec {
    version = "2.4";
    name = "biber-${version}";
    pn = "biblatex-biber";
    src = fetchurl {
      url = "mirror://sourceforge/project/${pn}/${pn}/${version}/${pn}.tar.gz";
      sha256 = "1gccbs5vzs3fca41d9dwl6nrdljnh29yls8xzfw04hd57yrfn5w4";
    };
  }
);
```

But for that to work you have to override as a downgrade from Biber 2.5 rather than an upgrade from Biber 1.9, (i.e., use the unstable channel) because 16.03 doesn't seem to have the right Perl dependencies.
