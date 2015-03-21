From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive's updmap fails with "can't locate TeXLive/TMUtils.pm" in @INC
Date: Sat, 21 Mar 2015 19:44:47 +0000
Message-ID: <6764.c84443372@nixpkgs.nixlore.dev>
In-Reply-To: <6764@nixpkgs.nixlore.dev>
References: <6764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6764#issuecomment-84443372
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the first few lines of `updmap`.

``` perl
my $TEXMFROOT;

BEGIN {
  $^W=1;
  $TEXMFROOT = `kpsewhich -var-value=TEXMFROOT`;
  if ($?) {
    print_error("Cannot find TEXMFROOT, aborting!\n");
    exit 1;
  }
  chomp($TEXMFROOT);
  unshift (@INC, "$TEXMFROOT/tlpkg");
}
```

Dynamic dependency resolution does not conform to the nix philosophy anyway. My proposal is to replace `kpsewhich -var-value=TEXMFROOT` with the appropriate `nix/store/...` value. And yes, I think the TeXLive aggregation directory should contain tlpkg.
