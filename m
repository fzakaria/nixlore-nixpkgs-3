From: "k32" <k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Sun, 10 Feb 2019 17:03:44 +0000
Message-ID: <53834.c462151531@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-462151531
X-GitHub-Login: k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome. I will drop my own tool then. Here https://github.com/NixOS/nixpkgs/pull/54115#issuecomment-460096334 I gathered some useful information about hex hashes, it may help.

There is an extremely cursed way of using hex hashes to fetch hex packages:

1) Create an intermediate fixed output derivation `A` downloading tar from hex
2) Unpack it
3) `cat VERSION metadata.config contents.tar.gz > $out` 
Hash of this derivation will match with the one from lock file, but the contents are unusable
4) Create another derivation that  drops everything from `A` up to gzip magic bytes (`1f 8b`) yielding a valid tarball
