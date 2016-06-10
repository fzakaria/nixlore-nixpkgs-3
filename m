From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 11:30:17 +0000
Message-ID: <16103.c225158945@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225158945
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, previously only the `bin` attribute was included as the top level package because packages that depended on a particular `go` package could still access the package via the `goPackages` namespace.

Not being able to install by attribute path will indeed annoy users but I don't think including all outputs in the same derivation is the way to go. I think the current design is technically more superior. @kamilchm I think your work in https://github.com/NixOS/nixpkgs/pull/16017 was an awesome start. Now I think we just need to bring back the `goPackages` namespace. However, this time `go-packages.nix` will have the following expression in it:

``` nix
go2nix = callPackage ../development/tools/go2nix { };
```

and `all-packages.nix` will then have:

``` nix
go2nix = goPackages.bin;
```

I think this will give us the following benefits:-
- Better architecture overall. If a package only depends on a particular `go` library, why bring that library's binaries along as well. Likewise, if we only need the binary, why pull in the source code too
- Namespaces are back, yay! Putting `go` packages into their own namespace makes it easier to name packages as they won't compete with other packages for the global namespace (ignoring the binaries for now)
- Brings back backwards compatibility for the most part
- Makes it easier to automate management of `go` packages in future
- This is similar to how most language communities on manage their packages in `nix`
- Takes us one step closer to matching `Haskell`'s ecosystem
- Makes it easier to tell which `go` packages are already in `nix`
