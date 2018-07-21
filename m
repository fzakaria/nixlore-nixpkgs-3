From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 13:43:50 +0000
Message-ID: <43825.c406797616@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406797616
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I mean that a Haskell package declares a dependency on some C library, then at build time compiles and runs some standalone C code that requires that library. With this solution the C program wouldn't link.

Well this only removes ldflags it if it has the ```package.conf.d``` directory. I guess it's possible for there to be a c library that also has a package.conf.d directory but it seems pretty unlikely (also unsupported by things like stack where I don't think they mess with ldflags at all).

I definitely agree that this is a hack but it seems much safer than moving ```$out/lib``` to ```$out``` while accomplishing the same thing. As I mentioned there, moving ```$out/lib``` will break the withPackages wrapper unless we have some sort of a workaround ready for the moved libdir.
