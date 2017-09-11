From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 19:19:26 +0000
Message-ID: <27923.c328631427@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328631427
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> That *is* done &ndash; the `*.drv` files are quite a lot canonicalized.

> Not to any reasonable degree. I just checked. Adding a single empty line
> to any shell script in `stdenv/generic` causes a mass rebuild.

> I remember stopping myself from fixing typos in comments of expressions
> I read (several times) because of the mass rebuild that caused.

Yes, but given that the builder can be any program, nix can't assume any kind of semantics in general.

> It also wouldn't work in general for packages because many packages refer to themselves [...]

The intensional store proposal does count on self-references not changing the hashes.  It's all in that old Eelco's thesis.

>> *We might even serve the ccache, similarly to current binary cache. (!!)*

> That could be cool, but the feasibility of it needs actual latency measurements.

`ping cache.nixos.org` would be expected a few dozen milliseconds, which seems usable to me, especially given enough build-parallelism, if you have a good network.
