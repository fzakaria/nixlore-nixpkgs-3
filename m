From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation for listings latex package
Date: Thu, 07 Jan 2016 07:32:46 +0000
Message-ID: <12174.c169586013@nixpkgs.nixlore.dev>
In-Reply-To: <12174@nixpkgs.nixlore.dev>
References: <12174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12174#issuecomment-169586013
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it not include path /nix/store/2xy5im1j892qk2al1hwpwymzjba5dlx0-texlive-listings.doc-1.5e?

I didn't have this path but now I have it with:

``` nix
{
texlive = texlive.combine {
  inherit (texlive) scheme-full;
  pkgFilter = pkg: pkg.pname == "listings" || (pkg.tlType != "doc" && pkg.tlType != "source");
};
}
```

Thanks
