From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: Allow specification of dependencies
Date: Wed, 24 Apr 2019 00:37:25 +0000
Message-ID: <56840.c486023465@nixpkgs.nixlore.dev>
In-Reply-To: <56840@nixpkgs.nixlore.dev>
References: <56840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56840#issuecomment-486023465
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like texlive doesn't provide information about the dependencies of individual packages. I also don't think any other distro packages texlive at a such small granularity as we do, so it might be that nobody else had to solve this problem before.

Gentoo does that even for non-Tex dependencies. For example the `minted` Tex package requires the Python dependency `minted` and they include this in their build file: https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-tex/minted/minted-2.4.1.ebuild#n19

I think this would be quite useful. Shouldn't be that hard to maintain - I don't expect Tex packages to change their dependencies very often.
