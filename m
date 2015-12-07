From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Mon, 07 Dec 2015 12:28:09 +0000
Message-ID: <10450.c162510989@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-162510989
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it's a good idea to open a PR to pass -L/path/to/compiletime/gmp in Idris's C backend?

Yes, I believe Idris should do that.

> I'm not sure the same thoughts on having gcc not hard-coded don't apply

IMHO, it's okay to expect users to configure their $PATH so that additional programs (like gcc) can be found, but expecting users to configure $LIBRARY_PATH etc. to make Idris run is too much. Idris should work out of the box, really, and then it should offer command-line flags that allow users to override the defaults if necessary.
