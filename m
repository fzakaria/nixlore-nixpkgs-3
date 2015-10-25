From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flash plugin via PPAPI -> NPAPI: how should I add this package?
Date: Sun, 25 Oct 2015 13:24:10 +0000
Message-ID: <10591.c150923162@nixpkgs.nixlore.dev>
In-Reply-To: <10591@nixpkgs.nixlore.dev>
References: <10591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10591#issuecomment-150923162
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting in connection with Firefox (and everyone else) [phasing out NPAPI](https://blog.mozilla.org/futurereleases/2015/10/08/npapi-plugins-in-firefox/) around the end of 2016 (and not intending to support PPAPI). They claim that flash will still be supported, but it's unclear if _this_ way of getting flash will be.

In chromium I see a plugin derivation that can build flash and widevine. That can be used completely without chromium (it just uses the src). We currently build the plugins at once, but we might better build each separately to improve sharing, I believe.
