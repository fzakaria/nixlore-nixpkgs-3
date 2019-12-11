From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Wed, 11 Dec 2019 10:07:20 +0000
Message-ID: <60371.c564470275@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#issuecomment-564470275
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to add a changelog to `ntl`. The changelog is available [here](https://www.shoup.net/ntl/doc/tour-changes.html). However linking to that page has two disadvantages:

- its not possible to directly link to the current version
- there is no guarantee that the page will be available in the future

The changelog is also available in `$src/doc/tour-changes.html` or `$out/share/doc/NTL/tour-changes.html`. It would be much nicer to link to one of those instead. We already mirror the source, so availability guarantees are much better. Also the relevant version will always be at the top.

However as far as I understand pointing to `$out` is problematic in a meta entry, since it requires a build in order to evaluate. Pointing to `src` is also problematic, even if a bit less so.

Opinions?
