From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 12:21:51 +0000
Message-ID: <36903.c372646806@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372646806
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really quite sure what's the best way to proceed here. I did have an ugly hack to fix this particular issue that I made while debugging which would ensure that particular `command` invocation is executed in bash. That was sufficient to fix the few builds I tried.

Not to derail this issue but to me it seems like the limited sandbox shell that's used on 17.09 + nixStable2 is causing a fair amount of issues. Aside from this particular instance it also cannot build anything based on gcc sources (fails in configure - https://github.com/NixOS/nixpkgs/issues/36754), can't build stdenv (a handful of different failures), produces broken Erlang package (https://github.com/NixOS/nixpkgs/issues/36823). Most of these could be fixed by providing a more feature-full sandbox shell (as is done on unstable / master) but that is also a bit problematic as nixStable2 can't even build `busybox` so there are bootstrapping issues..

So, yeah, not really sure what's the best way to go here :-(.
