From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Tue, 07 Jan 2020 20:55:21 +0000
Message-ID: <77238.c571768122@nixpkgs.nixlore.dev>
In-Reply-To: <77238@nixpkgs.nixlore.dev>
References: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238#issuecomment-571768122
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can script most of this by using `maintainers/scripts/find-tarballs.nix` to get all the URLs/hashes, fetching them and then doing `s/$sha1/$sha256` on the Nix expression. Or use tarballs.nixos.org to map sha1 hashes to sha512:
```
$ curl -v https://tarballs.nixos.org/sha1/e410a52dcff3d5c6c3d448b68a026d04ccd744be
location: /sha512/90ae204071cdab3b5e0da28709afa8ac0a5ee13737254cded76a6b8cf323ed2b42390aaa10dbb7935b2aaa57504ceba21306a7eaeea088ab85ee9bdb0a05b530
```
