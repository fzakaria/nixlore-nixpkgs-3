From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 08 Apr 2013 06:48:36 +0000
Message-ID: <445.c16035130@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-16035130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it's in stdenv-updates now. So according to @viric we shall use something like this?

```
profiledCompiler = with stdenv; (isi686 || isx86_64);
```

BTW, once we stabilize stdenv, we'll need to widen the amount of compiled packages. I'm sure there are still many build errors (currently not shown) due to gcc-4.7 step. IMHO we'll want to fix most of those **before** merging to master (usually easy via update or a patch from some other distro).
