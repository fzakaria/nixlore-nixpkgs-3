From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Mon, 05 Feb 2018 15:59:05 +0000
Message-ID: <34576.c363128790@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-363128790
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I should have looked here again while investigating. I finally found that same line as the cause why it was using gcc. :-)

I got it compiling, with a correctly used gcc 7. Rather than the minimal patch, I made a gcc7Stdenv so that the next person doing this is less likely to break darwin again. Also it's necessary to add CoreFramework --
 that's what originally broke racket 6.10.

I will remove gcc for racket on darwin in a second commit. But there's also a test in one of the racket packages that breaks, and I will investigate why before I make any PR.
