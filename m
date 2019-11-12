From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubygems with native extensions reference /bin/sh directly
Date: Tue, 12 Nov 2019 22:01:10 +0000
Message-ID: <73310.c553136457@nixpkgs.nixlore.dev>
In-Reply-To: <73310@nixpkgs.nixlore.dev>
References: <73310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73310#issuecomment-553136457
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come to think of it, this seems very plausible based on the error message above, as it's barfing on `/private/var/select/sh` rather than `/bin/sh` directly.

I still think it's a rubygems problem that it's running `/bin/sh` at all, but I'd love some pointers as to whether `/bin/sh` is supposed to be accessible to derivations.
