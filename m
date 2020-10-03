From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using inline-r error "dyld: Library not loaded: libR.dylib"
Date: Sat, 03 Oct 2020 17:25:31 +0000
Message-ID: <34202.c703136693@nixpkgs.nixlore.dev>
In-Reply-To: <34202@nixpkgs.nixlore.dev>
References: <34202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34202#issuecomment-703136693
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried

```
  prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
    substituteInPlace configure --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib"
    substituteInPlace configure --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
  '';
```

but sadly it did not work. I suppose I should open a new ticket.
