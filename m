From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Fri, 06 Nov 2015 08:22:07 +0000
Message-ID: <10834.c154342358@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154342358
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I was wrong, it seems to come from the differences in PATH: Lauching a non-pure shell and setting the PATH like it is set in a pure shell makes it fail too when I call `buildPhase`. So it's something on my machine (a very fresh install of OS X El Capitan) that needs to be accessed so the build succeeds.
Although, the error didn't look like a missing executable...
