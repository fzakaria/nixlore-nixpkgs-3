From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Tue, 04 Jul 2017 00:14:19 +0000
Message-ID: <26584.c312752831@nixpkgs.nixlore.dev>
In-Reply-To: <26584@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#issuecomment-312752831
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm confused.  That error is not happening for me because all my NixOS systems have a `/usr/bin/env` that points to the coreutils package in the nix store.  Even if I build with a sandbox that error doesn't occur:

~~~
nix-build . -A blackmagic --option build-use-sandbox true
~~~

Is it normal to patch all script interpreters in a `postPatch`?
