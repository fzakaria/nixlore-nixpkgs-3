From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Sat, 07 Feb 2015 20:09:26 +0000
Message-ID: <6221.c73380687@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-73380687
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example, this would help with 

``` nix
  wrapCC = wrapCCWith (makeOverridable (import ../build-support/cc-wrapper)) glibc;
```

which could turn into

``` nix
  wrapCC = wrapCCWith (makeOverridable (import ../build-support/cc-wrapper)) stdenv.libc;
```

Same with many other unnecessary `glibc` assumptions throughout the package universe.
