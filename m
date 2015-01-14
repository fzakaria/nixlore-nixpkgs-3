From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install ghc-7.8.4 on Mac Os : Yosemite
Date: Wed, 14 Jan 2015 18:23:27 +0000
Message-ID: <5768.c69964450@nixpkgs.nixlore.dev>
In-Reply-To: <5768@nixpkgs.nixlore.dev>
References: <5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5768#issuecomment-69964450
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more carefully at the stdenv bootstrap structure I set up on
joelteon/master, I'm pretty sure we could remove that requirement, since we
also stuff the extracted command-line tools (which we fetch ourselves) into
the store. Some trickiness around how frameworks work, and it would still
be impure, but it's not hard. Happy to explain details later if someone
wants to work on it. Or we can just wait for pure-Darwin to be ready :)

On Wednesday, January 14, 2015, John Wiegley notifications@github.com
wrote:

> Yes, this error is exactly what indicates that the command-line tools have
> not been installed.
> 
> Run these two commands:
> - xcode-select --install
> - sudo clang
> 
> Once both work, you should be good to go.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5768#issuecomment-69963935.
