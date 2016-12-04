From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Sun, 04 Dec 2016 10:25:32 +0000
Message-ID: <19496.c264695646@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-264695646
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this commit I get
```
error: attribute ‘overridePackages’ missing, at /tmp/example_inkscape.nix:4:13
```
when using the following expression
```
with import <nixpkgs> { };

let
  newpkgs = pkgs.overridePackages ( self: super: {
  } );
in newpkgs.inkscape
```
and a `.nixpkgs/config.nix` that doesn't contain any `packageOverrides`.
