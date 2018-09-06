From: "alexbiehl" <alexbiehl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable parallel building for backpack packages
Date: Thu, 06 Sep 2018 16:20:39 +0000
Message-ID: <46164.c419155481@nixpkgs.nixlore.dev>
In-Reply-To: <46164@nixpkgs.nixlore.dev>
References: <46164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46164#issuecomment-419155481
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk  @shlevy I checked again, it is not "multiple indefinite packages that are in parallel" it is "multiple hole-modules that are in parallel". Where a hole-module is a module that depends on a signature.

And when ghc hits these it will crash with 

```
Backpack typechecking not supported with -j
```
