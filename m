From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar: build on darwin
Date: Sat, 12 Mar 2016 01:01:44 +0000
Message-ID: <13853.c195620329@nixpkgs.nixlore.dev>
In-Reply-To: <13853@nixpkgs.nixlore.dev>
References: <13853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13853#issuecomment-195620329
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, looks better!

This doesn't build for me -- `Makefile` is not found. I think that's because unrar actually has `makefile` (notice casing) -- because you test it on case-insensitive FS on Mac OS X it doesn't affect you.

Also please use consistent indentation (look at `buildPhase` for example) and `postPatch` is preferred over `patchPhase` because we don't rule out applying other actual patches in the future.
