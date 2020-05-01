From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git man page references files that do not exist
Date: Fri, 01 May 2020 19:33:48 +0000
Message-ID: <86022.c622530979@nixpkgs.nixlore.dev>
In-Reply-To: <86022@nixpkgs.nixlore.dev>
References: <86022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86022#issuecomment-622530979
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should sed these links to upstream's http links?

I like this idea :)
I think we could e.g. set `MAN_BASE_URL` in `Documentation/Makefile` to `https://git-scm.com/docs/` (maybe there's even a versioned URL which would be better) to get links like this one https://git-scm.com/docs/user-manual.html#git-concepts (didn't test this approach yet, but I think it should work).

And if there's demand for it we could additionally add the `withHtmlDocs` flag later.

**Update:** There is some basic versioning (e.g. https://git-scm.com/docs/user-manual/2.21.0), but unfortunately that wouldn't work that well for us (wrong position in the URL + some strange behaviour for versions with no changes).
