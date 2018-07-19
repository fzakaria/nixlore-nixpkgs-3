From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Thu, 19 Jul 2018 14:55:34 +0000
Message-ID: <43755.c406305564@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406305564
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately that does break the build:

I think there is something not OK with the `callPackage` here, or we have to explicitly pass in things with `self`.

```
lib.fix' (lib.extends overrides (lib.extends packages (self: pkgs // {callPackage = pkgs.newScope self;})))
```

Create a new package set that extends `pkgs` with a `callPackage` that looks into the current `self` when passing arguments to function calls:
```
self: pkgs // {callPackage = pkgs.newScope self;}
```
Take our "overlay" of modifications and extend our new package set with it:
```
lib.extends packages (self: pkgs // {callPackage = pkgs.newScope self;})
```
Extend once more with `overrides` "overlay" and then fix the final set:
```
lib.fix' (lib.extends overrides (lib.extends packages (self: pkgs // {callPackage = pkgs.newScope self;})))
```
