From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: allow building hakyll with GHC 7.6.3
Date: Sun, 17 Aug 2014 08:38:25 +0000
Message-ID: <3639.c52416665@nixpkgs.nixlore.dev>
In-Reply-To: <3639@nixpkgs.nixlore.dev>
References: <3639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3639#issuecomment-52416665
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'm hugely in favor of deferring updates until all other packages have had a chance to adapt to the latest version of their dependencies. If that's not possible, then I also think it's okay to carry multiple versions around so that packages that can't deal with the latest version are built with an older one until they've had a chance to update. This approach is tricky, though, because we cannot mix multiple versions of the same library in one build, which is a compelling reason to avoid using older versions too much.

Anyway, in hakyll is a special case for me because the tool breaks, like, a _lot_, but when I report the issue, I usually find the maintainers unresponsive, disinterested, and sometimes even outright hostile. So I feel a certain degree of resignation when it comes to this particular package and I feel less inclined to jump through hoops to keep it building.
