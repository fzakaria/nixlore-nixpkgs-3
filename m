From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Mon, 25 Jan 2016 16:59:15 +0000
Message-ID: <11698.c174582785@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-174582785
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two lines in racket's `racket/collects/launcher/launcher.rkt` ([here](https://github.com/racket/racket/blob/f669eb4af58d07f4a60061e9507d5ef39e5c1612/racket/collects/launcher/launcher.rkt#L295) and [there](https://github.com/racket/racket/blob/f669eb4af58d07f4a60061e9507d5ef39e5c1612/racket/collects/launcher/launcher.rkt#L309)) that reset the PATH to `/usr/bin:/bin`. This might be a cause of this issue.

I already fixed a similar issue that made racket's `.sh` installer fail ([issue](https://github.com/racket/distro-build/issues/1) and [pull request](https://github.com/racket/distro-build/pull/2))
