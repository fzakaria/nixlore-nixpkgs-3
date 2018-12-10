From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] mpd: 0.20.23 -> 0.21.3
Date: Mon, 10 Dec 2018 00:35:50 +0000
Message-ID: <51766.c445597609@nixpkgs.nixlore.dev>
In-Reply-To: <51766@nixpkgs.nixlore.dev>
References: <51766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51766#issuecomment-445597609
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I'm not too fond of that either but stuck with the existing style / convention of the existing expression. Personally I wouldn't be even opposed to removing them all and just providing `mpd` with the feature set matching current default configuration though I suppose some users may rely on some flags being present in the current expression?

@Mic92 

>  Also how did you test all these combination of flags do even work?

I have not tested every possible permutation but for each flag I checked that at least the configure phase finds the required dependencies and proceeds to build. Enabling all of the features does result in a build failure (`chromaprint` support and one other feature that I can't remember right now would need fixing) but I didn't look into it too hard as I wasn't sure we will want to actually keep it.
The default configuration does work for me but as I said my personal use case is very simple.
