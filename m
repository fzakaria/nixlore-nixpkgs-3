From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python-cryptography to 1.0.
Date: Sun, 16 Aug 2015 09:34:41 +0000
Message-ID: <9274.c131512255@nixpkgs.nixlore.dev>
In-Reply-To: <9274@nixpkgs.nixlore.dev>
References: <9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9274#issuecomment-131512255
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most importantly, this change depends on #9257.

I believe it's the right thing to do, at least generally---without it, and even with the rev of the `py` dependency, python-cryptography will not build, and that does disable a number of packages, including the package that got me looking into this, `borg`.

That said, I did a nox-review run, and while I saw several failures that were clearly issues with the packages in question---a few source URLs no longer work---I am not certain that all the failures were of that sort, and I'm not 100% certain how to sort the wheat from the chaff.
