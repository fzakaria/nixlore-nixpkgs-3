From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: build with `--disable-python` by default
Date: Mon, 26 Aug 2019 07:28:11 +0000
Message-ID: <67452.c524750328@nixpkgs.nixlore.dev>
In-Reply-To: <67452@nixpkgs.nixlore.dev>
References: <67452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67452#issuecomment-524750328
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal that the version number doesn't match the url 2.3.1 vs 2.3.2 ?
"mirror://sourceforge/vde/vde2/2.3.1/${name}.tar.gz
I am fond of the pname/version distinction so that might be a complementary change.

When I change 2.3.1 to 2.3.2 I still get the same tarball with the same hash (the tarball's name is equal to `${name}`, so the version number is correct, but for some reason `2.3.1` is in the URL).

Regarding the `pname`/`version` thing: I'd actually prefer to get this changed all at once automatically for consistency reasons and so we don't have to do it manually :sweat_smile: 

> withPython might better stand the test of time (doesn't have to be changed once they upgrade to python3).

You're right. I mainly focused on the ongoing `python2` migration, however we might want to have this feature flag after that in case of python3 support as well. (Also, we currently pass `python2` into the package, so it's still rather obvious that `python2` is currently needed).
