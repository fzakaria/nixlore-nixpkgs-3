From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation for listings latex package
Date: Wed, 06 Jan 2016 14:16:22 +0000
Message-ID: <12174.c169333095@nixpkgs.nixlore.dev>
In-Reply-To: <12174@nixpkgs.nixlore.dev>
References: <12174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12174#issuecomment-169333095
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it not include path `/nix/store/2xy5im1j892qk2al1hwpwymzjba5dlx0-texlive-listings.doc-1.5e`? I _am_ getting that installed into the TeX env when using just

``` nix
{
  test = texlive.combine {
    inherit (texlive) scheme-basic listings;
    pkgFilter = pkg: pkg.pname == "listings" || pkg.tlType != "doc";
  };
}
```

However, I've got no idea how `texdoc` works.
