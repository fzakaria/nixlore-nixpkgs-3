From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update cgminer
Date: Sun, 30 Apr 2017 20:23:35 +0000
Message-ID: <25039.c298254687@nixpkgs.nixlore.dev>
In-Reply-To: <25039@nixpkgs.nixlore.dev>
References: <25039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25039#issuecomment-298254687
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they are not mutually exclusive, then don't bother with these flags, and just use the defaults. If users want to support other hardware, they can override the `configureFlags`. But, if you really do want to make it even easier, I could imagine a `compileFlags ? [ ]` which is a list of strings (e.g. `[ "ants1" "ants2" "icarus"]`).

Also, from their README
```
Q: What should I build in for a generic distribution binary?
A: There are a number of drivers that expect to be used on dedicated standalone
hardware. That said, the drivers that are designed to work generically with
USB on any hardware are the following:

--enable-avalon
--enable-avalon2
--enable-avalon4
--enable-avalon7
--enable-bflsc
--enable-bitfury
--enable-cointerra
--enable-drillbit
--enable-hashfast
--enable-hashratio
--enable-icarus
--enable-klondike
```
