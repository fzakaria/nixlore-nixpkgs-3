From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Fri, 05 Jun 2015 15:34:22 +0000
Message-ID: <8186.c109330839@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-109330839
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unjordy That would mean that whenever `rustRegistry` is updated, we would also have to change all the `depsSha256` hashes of all the packages that don't have a `Cargo.lock`, because `cargo update` may now decide to use a newer version of a library.

Can you give an example of a program that doesn't have `Cargo.lock`? It may be better to convince upstream to include `Cargo.lock` than for us to support programs that don't have it (unless there is a good reason for it).

Note that it shouldn't be necessary for libraries to have `Cargo.lock` because neither we nor `cargo` currently support building programs that link to libraries built in a separate package / derivation.

Instead, libraries are always built from scratch when we build the program that uses the library. In this case, the `Cargo.lock` of the program includes the locked versions of the libraries that the program uses.
