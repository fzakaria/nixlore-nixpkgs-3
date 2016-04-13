From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Wed, 13 Apr 2016 18:58:55 +0000
Message-ID: <14664.c209595566@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-209595566
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, armv5tel is flat out broken for another reason. use -A armv6l to reproduce instead.

I'll try using your branches as a basis, I guess, but why are there no smoke tests for crossDrvs? I find super-basic mistakes like nativeBuildInputs not properly being separated from buildInputs all the time.

I plan to fix up some of these cross targets myself, with the end-goal being root FS generation for embedded systems. I'm not even close.
