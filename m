From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Thu, 04 Jul 2019 00:16:17 +0000
Message-ID: <26681.c508294440@nixpkgs.nixlore.dev>
In-Reply-To: <26681@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#issuecomment-508294440
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the complications around disabling HSTS, I wouldn't like to see it enabled implicitly (like by `recommendedTlsSettings`), but I would love to have an option just like the suggested `sslStrict` for doing it manually, but easily.

(Incidentally, are there any functions in nixpkgs for dealing with units of time? It would be cool to have `maxAge = lib.daysToSeconds 365` (or something more structured) instead of `31536000`.)

Is anyone else working on this? If not, I will make a PR for `sslStrict` when I find the time.

## About sending `max-age=0` by default

I am also in favor of not sending the header at all if `enable = false` (i.e. by default). I'm not an expert on this, but I believe in some imperfect configurations, some pages on a domain might provide `max-age=31536000` while other pages (perhaps served by a different server) serve no HSTS header at all - the browser will still force those non-HSTS pages to load as HTTPS as long as it has seen any HSTS page on the domain previously within the `max-age` window. But if those non-HSTS pages were to send `max-age=0` by default, without the sysadmin's knowledge, HSTS would effectively be getting turned on and off depending on which pages are visited.

tl;dr: We should only send `max-age=0` when the sysadmin specifically chooses to do so, because I think it's a non-trivial decision and we can't be certain the default won't cause problems.
