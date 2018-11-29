From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Thu, 29 Nov 2018 11:24:03 +0000
Message-ID: <51221.c442799299@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-442799299
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should just patch this in cctools' ranlib (using futimens/utimensat instead of utime when available). This is very broken and I'm guessing could lead to bad parallel builds across all packages.

I think we should. This could definitely affect other things, and upstreams are probably not going to come across it if they're using Apple's ancient make.

We should also try reporting to Apple, of course, but good luck getting anywhere with that.
