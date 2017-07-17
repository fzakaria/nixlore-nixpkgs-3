From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix html5lib error
Date: Mon, 17 Jul 2017 12:19:15 +0000
Message-ID: <27290.c315739866@nixpkgs.nixlore.dev>
In-Reply-To: <27290@nixpkgs.nixlore.dev>
References: <27290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27290#issuecomment-315739866
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that when calibre uses html5lib directly, it depends on html5lib_0_9999999, while other code uses mechanize instead, which acts as a wrapper around the newer html5lib (thus not exposing the new html5lib to most of calibre).

I doubt it picks the correct version depending on what code is used. Instead, I think the parts of `mechanize` that are used work fine with another version of `html5lib`.

I'll merge this but its very fragile. Unfortunately I don't see any other solution either.
