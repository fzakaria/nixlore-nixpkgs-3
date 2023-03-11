From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides cannot override findutils.
Date: Sat, 11 Mar 2023 03:22:12 +0000
Message-ID: <44810.c1464809854@nixpkgs.nixlore.dev>
In-Reply-To: <44810@nixpkgs.nixlore.dev>
References: <44810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44810#issuecomment-1464809854
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can repro 

```
nix-repl> (import ./. { config = { packageOverrides = p: { findutils = p.findutils.overrideAttrs (_: { doCheck = false; }); }; }; }).findutils
«derivation /nix/store/bws1cf40ww41wdbmhbhkjvsknba7q7bs-findutils-4.9.0.drv»

nix-repl> (import ./. {}).findutils
«derivation /nix/store/bws1cf40ww41wdbmhbhkjvsknba7q7bs-findutils-4.9.0.drv»
```

but overlays work fine so just use those

```
nix-repl> (import ./. { overlays = [ (self: super: { findutils = super.findutils.overrideAttrs (_: { doCheck = false; }); }) ];}).findutils
«derivation /nix/store/94ya4rhyk66vvvjgs2szybm198s7j4ci-findutils-4.9.0.drv»

nix-repl> (import ./. { overlays = [ (self: super: { findutils = super.findutils.overrideAttrs (_: { doCheck = false; }); }) ];}).findutils.doCheck
false

nix-repl> (import ./. { }).findutils
«derivation /nix/store/bws1cf40ww41wdbmhbhkjvsknba7q7bs-findutils-4.9.0.drv»
```
