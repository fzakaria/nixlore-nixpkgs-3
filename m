From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 14:03:51 +0000
Message-ID: <16103.c225190535@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225190535
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm the difference between binary packages and libraries is not so clear cut. Some binaries are also libraries. Take `vault` for example. Its `main` package is in `github.com/hashicorp/vault` but it also has a few packages under that which can be easily reused by other binaries and libraries alike.

I totally understand your point about projects that use multiple languages. This is why I'm a big fan of https://github.com/NixOS/nixpkgs/pull/16017. I agree that stuffing full derivations of all the packages of a particular language in one file is bad and a maintenance nightmare. However, IMHO having a `go-packages.nix` that only has a bunch of `callPackage`s (like we already do in `all-packages.nix` anyway) is not so bad.

Projects that are not clearly defined do not have to go under one language namespace. If they have different libraries for different languages then the respective languages can also create packages under their own namespaces that point to the relevant path of that package's source tree. The binary of the package itself can then directly go in `all-packages.nix`.

I wasn't suggesting that we include multiple derivations of the same package like `Haskell` does eg `lts-5_11`, `lts-5_12`, `lts-5_13` etc but that we `callPackage` from that file like they do. I brought `Haskell` up because to me it seems like they have the most respected ecosystem on `nix` as far as language support goes (if posts in the mailing list are anything to go by).
