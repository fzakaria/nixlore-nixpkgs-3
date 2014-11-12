From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stumpwm: update and refactoring
Date: Wed, 12 Nov 2014 15:13:57 +0000
Message-ID: <4387.c62732995@nixpkgs.nixlore.dev>
In-Reply-To: <4387@nixpkgs.nixlore.dev>
References: <4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4387#issuecomment-62732995
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c 
> I couldn't find it. :( I tried to add it to `lisp-packages.nix`, but compilation failed due to a `package ASDF missing` error. 

It is true — I added it and immediately said that clx-truetype is
packaged. At the moment I made my statement, I didn't lie!

As for missing ASDF: it is needed by documentation build that also would
like to have a working TeX. I decided that StumpWM build shouldn't 
depend on TeXLive and bailed out.

I tested that the packages I have added _load_ fine, so if you find some
problems — let me know. But CLX-Truetype being a pure lisp package, it 
should work just fine.
