From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change aspell configure to use $out/lib/aspell
Date: Wed, 16 Apr 2014 08:10:54 +0000
Message-ID: <2282.c40573690@nixpkgs.nixlore.dev>
In-Reply-To: <2282@nixpkgs.nixlore.dev>
References: <2282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2282#issuecomment-40573690
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor nit: the syntax $$out means that the string `$out/...` is passed to configure. This ends up being the proper store path only because configure doesn't quote the parameter every time it should, so it's evaluated twice internally. This may work -- or it may not., depending on the behavior of future versions of Autoconf/Automake. A more robust way to achieve the same thing is:

```
preConfigure = ''
  configureFlagsArray=(
    --enable-pkglibdir=$out/lib/aspell
    --enable-pkgdatadir=$out/lib/aspell
  );
'';
```

This snipped evaluates the $out part as part of the build script and passed the correct store path to configure.
