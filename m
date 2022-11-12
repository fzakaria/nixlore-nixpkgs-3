From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/doc: Source links are broken, pointing at "release-19.09"
Date: Sat, 12 Nov 2022 11:19:54 +0000
Message-ID: <66917.c1312457449@nixpkgs.nixlore.dev>
In-Reply-To: <66917@nixpkgs.nixlore.dev>
References: <66917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66917#issuecomment-1312457449
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two different things here:

- The revision used for the links to *option declarations* in the NixOS manual (what this issue is about AFAICT) is currently determined by `lib.trivial.release`, which points to the *next* release on the unstable branches, hence the broken links. ~~This is fixed by the introduction of `manualRevision` in https://github.com/NixOS/nixpkgs/pull/199363.~~
- The revision used for the links to the sources of *library functions* in the nixpkgs manual, which is determined by [nixpkgs/doc/doc-support/lib-function-locations.nix](https://github.com/NixOS/nixpkgs/blob/86f31274eb5e26cdb9f062ac7cbf06514ead1491/doc/doc-support/lib-function-locations.nix#L60). This doesn't seem too broken, except that it points to master even in the stable manual, so it should probably be made to use `manualRevision` as well.
