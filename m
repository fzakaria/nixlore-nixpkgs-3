From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: LAPACKE
Date: Sun, 15 Sep 2019 09:30:44 +0000
Message-ID: <68811.c531550126@nixpkgs.nixlore.dev>
In-Reply-To: <68811@nixpkgs.nixlore.dev>
References: <68811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68811#issuecomment-531550126
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LAPACKE provides the C library version of LAPACK. I would recommend taking look at `openblas` first, which comes with a C interface per default. Morever, `openblas` is highly optimized  for performance the preferred choice the days.
However, if you want LAPACKE specifically you can just use a override of lapack which enables LAPACKE:
```
liblapacke = liblapack.overrrideAttrs(x: { cmakeFlags = x.cmakeFlags ++ [ "-DLAPACKE=on" ]; })
```


I am not sure why debian creates a seperate package for it since it looks like lapacke just creates an additional library and some C header files. We could  just add the cmake flag to liblapack in nixpkgs.
