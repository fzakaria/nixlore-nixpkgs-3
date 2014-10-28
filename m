From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Optional tor static builds
Date: Tue, 28 Oct 2014 15:59:30 +0000
Message-ID: <4699.c60780312@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699#issuecomment-60780312
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with having static variants of packages? No other distro has
this, that's advantage of nix.
On Oct 28, 2014 5:13 PM, "Eelco Dolstra" notifications@github.com wrote:

> I feel this use case is a bit too specific for Nixpkgs, which is a
> collection of packages to be run in Nix, not for building packages to be
> run outside of Nix. You can also do this out-of-tree in a slightly hacky
> way:
>
> with import <nixpkgs> {};
>
> lib.overrideDerivation (tor.override {
>   stdenv = makeStaticBinaries stdenv;
>   libevent = libevent.override { stdenv = makeStaticLibraries stdenv; };
>   openssl = lib.overrideDerivation openssl (attrs: { postInstall = ""; });
>   zlib = zlibStatic;
> }) (args: {
>   CFLAGS = "";
>   NIX_LDFLAGS = "-ldl";
> })
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4699#issuecomment-60771520.
