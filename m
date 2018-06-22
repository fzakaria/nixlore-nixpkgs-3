From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hslua broken on i686
Date: Fri, 22 Jun 2018 08:55:07 +0000
Message-ID: <39470.c399372280@nixpkgs.nixlore.dev>
In-Reply-To: <39470@nixpkgs.nixlore.dev>
References: <39470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39470#issuecomment-399372280
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting shows, it was at first broken at 9f30660e02102af6ca2976048d2ecea3a3e35639, which was a rather big hackage update.

I found further that it appeared to be fixed around 30ff9ca1958 and ab6d08132daea7cfc8437027f156d6bf9f64941a, which are python and python-cffi upgrades, and the new breakage was introduced by 47c09dff6232fe7e4f418fe649ec4483915c1609, which is a sqlite update, but I have repeated this bisect and removed the impurity of using build result from a non-NixOS builder and now all those recent builds fail. But I had a working build with 18.03 at Jun 06, so there must be a hidden impurity when cross-compiling from 64bit to 32bit or when compiling on a non-NixOS host.
