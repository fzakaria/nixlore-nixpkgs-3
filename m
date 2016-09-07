From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 17:43:49 +0000
Message-ID: <18386.c245360525@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245360525
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson did you take into account the bootstrap phases? the stdenvs themselves still call all packages, so as far as I can tell the importing in both directions occurs. I'd agree that let's just get something merged at this point, but I believe insofar that you do attack the circular imports stuff, we fix it in opposite ways. I believe mine patch does fix cross-compiling, full stop, but I haven't tested this in a while.

There is also no mass rebuild risk with mine I believe, but perhaps I haven't done enough work on cross compiling itself?
