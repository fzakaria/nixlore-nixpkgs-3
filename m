From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go 1.11 fails with crypto/x509 and cgo
Date: Mon, 15 Jul 2019 21:21:00 +0000
Message-ID: <56348.c511574720@nixpkgs.nixlore.dev>
In-Reply-To: <56348@nixpkgs.nixlore.dev>
References: <56348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56348#issuecomment-511574720
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if anyone else here has checked-in on IRC, but I had some help from `abarthur` and `teto`:
- https://logs.nix.samueldr.com/nixos/2019-07-12#1562897432-1562900487;

(also)
- https://logs.nix.samueldr.com/nix-darwin/2019-04-12

To paraphrase, for those that aren't familiar:

Nix uses headers downloaded from Apple, rather than the Xcode ones:
- https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/darwin/apple-sdk

... which fits the Nix ethos around encapsulated/isolated builds and not leaving headers as droppings in the "real" f/s.

The Nix-provided `clang` doesn't know about system headers, and (rightly) doesn't have access to the above headers by default.
Adding the right `CGO_CFLAGS`/`CGO_LDFLAGS`/etc or overriding `CC` bypasses this.

The technically correct thing to do is to drop into a `nix-shell` with the right compilation targets as per https://nixos.wiki/wiki/Go now makes a lot more sense with the additional context.

It doesn't (yet) help me when VSCode spits the dummy because it doesn't know how to leverage `nix-shell` instead — but I'm slowly looking into what config I can adjust.
