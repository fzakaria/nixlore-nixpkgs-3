From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Sat, 20 Jan 2018 18:34:55 +0000
Message-ID: <34086.c359192306@nixpkgs.nixlore.dev>
In-Reply-To: <34086@nixpkgs.nixlore.dev>
References: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-359192306
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed my overlay invoked trace above is actually a file loaded trace.  Moved it down into the overlay function itself to fix this
```nix
builtins.trace "file loaded" (
  self: super: builtins.trace "overlay invoked" ({
    gnupatch = builtins.trace "gnupatch invoked" (
      super.gnupatch.overrideAttrs (builtins.trace "override invoked" (
        old: {
          configureFlags = builtins.trace (old.configureFlags or []) (
            old.configureFlags or [] ++ [ "--disable-merge" ]
          );
        }
      ))
    );
  })
)
```
```bash
nix-instantiate --eval --expr '(import <nixpkgs> {}).gnupatch.configureFlags'
```
```nix
trace: file loaded
trace: overlay invoked
trace: overlay invoked
trace: gnupatch invoked
trace: gnupatch invoked
trace: override invoked
trace: override invoked
trace: [ ]
trace: [ "--disable-merge" ]
[ "--disable-merge" "--disable-merge" ]
```
and we see the overlay is actually being twice.

This makes more sense.  Perhaps it is as simple as the overlay stack accidentally being duplicated somewhere?  I think I was wrong to think it had something to do with `overlayAttrs` as the traces indicate the overlay is being  applied twice even without `overlayAttrs`.
```nix
builtins.trace "file loaded" (
  self: super: builtins.trace "overlay invoked" ({
    gnupatch = "move along";
  })
)
```
```bash
nix-instantiate --eval --expr '(import <nixpkgs> {}).gnupatch'
```
```nix
trace: file loaded
trace: overlay invoked
trace: overlay invoked
"move along"
```
Cheers!  -Tyson
