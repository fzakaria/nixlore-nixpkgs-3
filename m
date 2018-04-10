From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 15:46:46 +0000
Message-ID: <38639.c380149555@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380149555
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm utterly confused. I thought the point of the(se) change(s) to have separate options for allowing build of packages marked with `meta.broken = true;` and allowing build of packages with `meta.platforms` not containing the current system. That itself makes sense to me.

However, now (not necessarily due to this commit but whatever introduced this `enableIfAvailable` thing) if you set `config.allowUnsupportedPlatform` due to this use case @periklis mentioned ("to get linux-pinned packages built on other platforms, e.g. try to fix those and enable unix"), you also get as a a side effect some packages that used to build fine start breaking because now `enableIfAvailable` affects this package that used to work fine. And there's no way of opting out of *that* side-effect.

Did I understood this correctly? If so this sounds like a massive unsuspecting footgun.
