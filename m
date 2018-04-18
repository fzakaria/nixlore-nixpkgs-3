From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 18 Apr 2018 12:52:31 +0000
Message-ID: <38991.c382375706@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-382375706
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, my current thoughts are:

1. NixOS should use the version specific env vars always
2. We should only bump the version specific env vars when there is a locale archive format change (which seems to be pretty rare...)
3. (the controversial piece) In the release *before* we bump to an incompatible glibc, we should also set the *next* version-specific env var, requiring us to build the next version's glibcLocales.

So, concretely this would mean:

1. Change master to set only `LOCALE_ARCHIVE_2_27`
2. Change 18.03 to set `LOCALE_ARCHIVE_2_11`
3. Change 18.03 to set `LOCALE_ARCHIVE_2_27` to point to a glibc 2.27 locale archive

Since this is a somewhat sweeping change, I'd appreciate some additional thoughts on this. @peti @edolstra thoughts?
