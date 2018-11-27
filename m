From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Tue, 27 Nov 2018 19:29:29 +0000
Message-ID: <50923.c442186229@nixpkgs.nixlore.dev>
In-Reply-To: <50923@nixpkgs.nixlore.dev>
References: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923#issuecomment-442186229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you maybe add an better error message if somebody is using the sqlite file or change the name of the cache file? I had to use strace to find out why carnix failed to update for me, other people might not find out the reason for that.

Can you make an concrete example how I have to run `carnix merge`? It does not accept multiple arguments:

```
[nix-shell:~/git/nixpkgs/pkgs/build-support/rust]$ cp crates-io.nix crates-io2.nix
[nix-shell:~/git/nixpkgs/pkgs/build-support/rust]$ carnix merge crates-io.nix crates-io2.nix
error: Found argument 'crates-io2.nix' which wasn't expected, or isn't valid in this context

USAGE:
    carnix merge [file]

For more information try --help
$ cat crates-io.nix | carnix merge
{ lib, buildRustCrate, buildRustCrateHelpers }:
with buildRustCrateHelpers;
let inherit (lib.lists) fold;
    inherit (lib.attrsets) recursiveUpdate;
in
rec {
}
$ carnix merge crates-io.nix
{ lib, buildRustCrate, buildRustCrateHelpers }:
with buildRustCrateHelpers;
let inherit (lib.lists) fold;
    inherit (lib.attrsets) recursiveUpdate;
in
rec {
}
```
