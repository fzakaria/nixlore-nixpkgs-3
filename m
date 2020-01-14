From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: build some unfree packages locally
Date: Tue, 14 Jan 2020 18:42:58 +0000
Message-ID: <68627.c574315288@nixpkgs.nixlore.dev>
In-Reply-To: <68627@nixpkgs.nixlore.dev>
References: <68627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68627#issuecomment-574315288
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Perhaps it deserves to be marked with own flag, or bot-maintained `(build time) / (download time)` value so the builder could be better informed making local vs. remote decisions.

I would say that `preferLocalBuild` is such a flag. The change was updating a few unfree packages where it made sense to set it; in general that flag gets set either for binary packages (and being binary is highly correlated with being unfree, thus the wording), or for really trivial builders.

Keeping a good track of build time could be useful for many things, but nobody has invested sufficient effort to make it happen yet.
