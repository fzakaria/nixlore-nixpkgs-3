From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go package support
Date: Wed, 25 Jun 2014 21:03:21 +0000
Message-ID: <3080.c47158406@nixpkgs.nixlore.dev>
In-Reply-To: <3080@nixpkgs.nixlore.dev>
References: <3080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3080#issuecomment-47158406
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lethalman notifications@github.com writes:

> Great work. However static linking is bad, what about this?
> http://golang.org/doc/install/gccgo It seems it's able to dynamic link
> binaries. If there's a remote possibility to have dynamic linking, it's
> better to investigate the possible solutions in my opinion.

While I agree in general, the current "spirit" of go is to use static
linking. There have been lots and lengthy discussions about this on
their mailing list and it's not going to change soon.

gccgo is nice, but it lags somewhat behind the "official" go
implementation (+ core libs), which seems to have gained even more
development-speed as of late.

It would be great if we are able to switch between implementations
easily, but as a start, I would prefer to get the "main" one working
first. Yes, this means having to deal with static linking.
