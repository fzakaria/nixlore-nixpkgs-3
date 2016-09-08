From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Thu, 08 Sep 2016 22:52:06 +0000
Message-ID: <8849.c245766540@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-245766540
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wine's mixed 32/64 (wow) build first builds the 64bit version and then compiles 32bit binaries with a flag that makes them call out to their 64bit pendants on encountering win64 code.
So a full set of wine's dependencies is required as 32bit code, hence the reliance on  pkgsI686Linux on x86_64.

wine's 64bit support is a long shot from its 32bit mode and not considered well supported. Also, suprisingly few windows applications seem to be win64, even today. Probably because everybody is transitioning to .net anyway.

Bottom line, even if wine64/wineWow works on OSX, wine32 is the one we'd want to have working first.

Can anybody speak to compiling 32bit code on OSX? If we don't have an equivalent to pkgsI686Linux, maybe we can make one to support wine's dependencies?
