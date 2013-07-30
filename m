From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Tue, 30 Jul 2013 09:20:54 +0000
Message-ID: <492.c21778913@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-21778913
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, let's put the symlinks from profile (no idea how to do that, but let's see).

extra-search-dir only tells virtualenv where to find setuptools/pip eggs (which we should use to achieve better purity), so that's not really an option.

From #pypa:
```
23:50 < iElectric> I'm still searching for a way to tell virtualenv about "extra packages"
23:51 < iElectric> the idea is to whitelist what system packages can it see
23:56 < dstufft> iElectric: don't think you can easily right now
23:56 < dstufft> without symlinking
23:57 < dstufft> I think Nick was working on something to enable that in the import lib Sig though
```
