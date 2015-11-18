From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: use autoconf patch and remove in-house patching
Date: Wed, 18 Nov 2015 16:58:31 +0000
Message-ID: <11127.c157778083@nixpkgs.nixlore.dev>
In-Reply-To: <11127@nixpkgs.nixlore.dev>
References: <11127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11127#issuecomment-157778083
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh in case you wonder why I removed linkStatic: it is nowhere used in the repository. You can check with:

https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=linkstatic

I did find some old traces to a linkStatic enabled bzip2 in the git history, and apparently at some point static builds of bzip2 were used for bootstrap purposes. But this got removed, so I thought it made sense to chuck it out with this patch as well.
