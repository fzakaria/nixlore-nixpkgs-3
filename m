From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Thu, 23 Apr 2020 10:19:20 +0000
Message-ID: <85823.c618316957@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-618316957
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about the use of locale archive _during_ the build? I don’t think it will behave differently, because during the build `LOCALE_ARCHIVE` is normally set, I believe. But if it can happen that it is not set, the only reasonable choice is to default it to `${pkgs.glibc}/lib/locale/locale-archive` (i.e. item 3 in the list).

I think the current version of the patch achieves this, but what I’m proposing is to default it during the build by the way of setting `LOCALE_ARCHIVE` rather than in the patch. This way the behaviour during the build will be the same (as far, as I can tell) and the behaviour in runtime will be better.
