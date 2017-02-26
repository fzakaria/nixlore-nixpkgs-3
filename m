From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk24x: mark as insecure
Date: Sun, 26 Feb 2017 21:27:11 +0000
Message-ID: <23225.c282589034@nixpkgs.nixlore.dev>
In-Reply-To: <23225@nixpkgs.nixlore.dev>
References: <23225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23225#issuecomment-282589034
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last webkitgtk 2.4x. release was on 2016-04-10, see https://webkitgtk.org/news.html.

We're probably vulnerable to most of the issues in the advisories starting with and including WSA-2016-0004: https://webkitgtk.org/security.html

We could just refer to the relevant WSA urls or even just the security page.

I think `knownVulnerabilities` is more fitting than `broken` because lots of people seem have `allowBroken` in their nixpkgs configs as a workaround for a package at some point but never removed it.
