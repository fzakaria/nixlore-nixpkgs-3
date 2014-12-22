From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add optional backends to matplotlib.
Date: Mon, 22 Dec 2014 20:37:32 +0000
Message-ID: <5437.c67886549@nixpkgs.nixlore.dev>
In-Reply-To: <5437@nixpkgs.nixlore.dev>
References: <5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5437#issuecomment-67886549
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it doesn't seem like it does :-(

In fact, the gtk3 backend doesn't build at all for me now, although it did before. I believe I may have had a stray DISPLAY environment variable when I built it before and now the build hangs for gtk3. In any case, when I inject a DISPLAY variable and build it I unfortunately get the same error as in #4500.

Let me therefore make another commit to this pull request simplify the change to only include Ghostscript and gtk2 as optional backends. It's probably best for the others to be revisited later if there is interest. My original intent was to include gtk2 to be able to package [pytrainer](https://github.com/pytrainer/pytrainer/wiki). For which I will make a different pull request once matplotlib has a gtk2 backend. I know for certain that the gtk2 backend for matplotlib works :-)
