From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Wed, 09 Sep 2015 02:26:15 +0000
Message-ID: <9680.c138757944@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-138757944
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a starting point for me to read up on how this works by any chance?

Not yet, everything is still very much in flux. It's a process of continually tweaking the infrastructure to fix programs that break.

> Regarding the immutable sycoca db, how does it work with optional dependencies like kparts, kipi plugins, etc?

It doesn't. Runtime (optional) dependencies are against the Nix Way because they prevent reproducible program behavior. All those runtime dependencies will now be built-in.
