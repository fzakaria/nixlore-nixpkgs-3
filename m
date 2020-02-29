From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 29 Feb 2020 17:47:00 +0000
Message-ID: <68115.c592973395@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-592973395
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar disabling sandboxing didn't fix it. For the record, all of the test failures look like this:

```
t/00-basic-types.t ............ WARNING **: Failed to load shared library '/nix/store/iaqncam6zxha0d1jgz5bnfhg3kbv5izj-perl5.30.1-Glib-Object-Introspection-0.048/lib/libregress.so' referenced by the typelib: /nix/store/iaqncam6zxha0d1jgz5bnfhg3kbv5izj-perl5.30.1-Glib-Object-Introspection-0.048/lib/libregress.so: cannot open shared object file: No such file or directory at /tmp/nix-build-perl5.30.1-Glib-Object-Introspection-0.048.drv-0/Glib-Object-Introspection-0.048/blib/lib/Glib/Object/Introspection.pm line 110.
Could not find GType for package Regress::TestObj at ./t/inc/setup.pl line 33.
Compilation failed in require at t/00-basic-types.t line 3.
BEGIN failed--compilation aborted at t/00-basic-types.t line 3.
```

I've now added `doCheck = false;` to this package.
