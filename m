From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: generalize beam related interpreters and packages
Date: Tue, 28 Feb 2017 12:59:15 +0000
Message-ID: <17240.c283032424@nixpkgs.nixlore.dev>
In-Reply-To: <17240@nixpkgs.nixlore.dev>
References: <17240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17240#issuecomment-283032424
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have a go at this sometime soon, if no one beats me to it.

-----


This seems as good a place as any to ask: why can't I run dialyzer on a project that uses crypto with an erts built from the existing `R19.nix`? I rebuilt with `enableDebugInfo = true` and confirmed manually that my `crypto` module indeed has an abstract code chunk, but `dialyzer` claims otherwise... I tried setting `ERL_LIBS` appropriately to no avail...

**Edit**: The problem above has to do with a weird zlib issue and has been resolved in a more recent OTP release. I've opened #23330 to update to 19.2.3 and it works!
