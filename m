From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When to rebase, and when not to?
Date: Tue, 11 Jul 2017 13:48:20 +0000
Message-ID: <27298.c314449034@nixpkgs.nixlore.dev>
In-Reply-To: <27298@nixpkgs.nixlore.dev>
References: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298#issuecomment-314449034
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I consider PRs to be more like sending patches over email: they don't exist in a "long running branch" because they're just in email. They're only fixed in time and immutable once they get pulled by the maintainer and incorporated in to an upstream long running branch. It is just (IMO) a bit of an accident that GitHub made all our emails out on the public stage of public branches :)

Thanks for clarifying this. I read too fast the first time and did not take on board what you were saying.

This is the centralized workflow. The upstream master branch is special, its history is the one that counts, and all other histories are ephemeral. This implies that people should only merge other branches, like my `pharo6` branch, if they are prepared to manually resolve any conflicts with the version that will later arrive via master. (If people are not prepared to deal with conflicts manually then they will need to wait for changes to propagate via master so that they have acquired a stable history that git can use to merge automatically.)

The [Git DMZ Flow](https://gist.github.com/djspiewak/9f2f91085607a4859a66) makes an interesting contrast if you are feeling philosophical.
