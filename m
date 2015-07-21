From: "dwars-loeper" <dwars-loeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix dependency sytem breaks perl
Date: Tue, 21 Jul 2015 10:27:17 +0000
Message-ID: <7800.c123256250@nixpkgs.nixlore.dev>
In-Reply-To: <7800@nixpkgs.nixlore.dev>
References: <7800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7800#issuecomment-123256250
X-GitHub-Login: dwars-loeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess that this is a general problem of all packages that can be later augmented with modules, plugins or what not.  On a normal Linux that path will often be burnt in, such that it works out of the box.  Then from a user perspective I would argue that all such setups are broken in Nix.
Therefore I really think Nix needs a general solution for allowing a profile to inject a path into an exe and so.  Rather than some libperl.so specific functionality, this would have to be some ld magic where a small wrapper can override the original path.  Maybe the elf section containing the path can be invalidated and replaced with one from the wrapper...
