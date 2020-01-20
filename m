From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Mon, 20 Jan 2020 15:29:48 +0000
Message-ID: <77761.c576323614@nixpkgs.nixlore.dev>
In-Reply-To: <77761@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#issuecomment-576323614
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais Taking a look at it now, I believe the `CMakeLists.txt` file
> has changed since I made that patch. I don't have access to a macOS
> machine to test building synergy. What are your thoughts on leaving
> the patch there for someone in the future who is interested in fixing
> this? It may be useful to them even though it doesn't apply, as I
> suspect that removing the patch, Synergy will still not build on
> Darwin.

We should either fix the patch or remove it.  Otherwise, the thing that
first stops it from building will be a broken patch we left there, and
even if this Synergy or some future thing did build without the patch
our package would still be broken.

Have you checked it isn't an easily fixed conflict?  We can try to build
on OfBorg either with an updated patch, or without a patch.
