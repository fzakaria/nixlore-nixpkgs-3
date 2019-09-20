From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emoji Fonts Crash st
Date: Fri, 20 Sep 2019 11:45:29 +0000
Message-ID: <69073.c533519895@nixpkgs.nixlore.dev>
In-Reply-To: <69073@nixpkgs.nixlore.dev>
References: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073#issuecomment-533519895
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unfortunate, but choosing between triggering a bug in few programs and eschewing a feature in most of others, I think we should choose the former.

We should mention the issue in the release notes.

Possible hacks:
* disabling `enableDefaultFonts`
* installing font with fallback glyphs (e.g. `twemoji-color-font`) and setting it as default. Though, I am not actually sure the font will be picked up when it does not contain colour glyphs in supported format. And unfortunately, we do not have any supported colour font with fallback glyphs.
* Modifying the fontconfig configuration not to use emoji points in libXft (not sure if there is a property allowing to detect it.)
