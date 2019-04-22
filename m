From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LilyPond: Fix configure error - incorrectly detected fontforge version
Date: Mon, 22 Apr 2019 10:21:06 +0000
Message-ID: <59937.c485385339@nixpkgs.nixlore.dev>
In-Reply-To: <59937@nixpkgs.nixlore.dev>
References: <59937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59937#issuecomment-485385339
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill  Thanks for help, I tried autoreconfHook before, but didn't know about NOCONFIGURE=1 which led to problems that I workarounded with the direct use of automake...
The oriignal issue is with the pre-generated configure script - it gets fontforge version correctly, it prints what on screen looks like never version that lowest required but then comparsion goes south probably and error is reported incorrectly. Oh, nice world of build systems and especially autoconf/automake ;-) in this particular case.
