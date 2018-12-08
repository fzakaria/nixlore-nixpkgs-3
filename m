From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Future of package updaters in Nixpkgs
Date: Sat, 08 Dec 2018 22:27:57 +0000
Message-ID: <50665.c445494601@nixpkgs.nixlore.dev>
In-Reply-To: <50665@nixpkgs.nixlore.dev>
References: <50665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50665#issuecomment-445494601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a good change I think, however I'm worried about 2 things:
1. How can we guarantee that we won't update a package that has breaking changes to other packages that depend on it? It's going to be a problem if there's a major breaking revision from say, GTK. Now, that probably won't happen since (most) developers keep backwards compatibility and a stable API in mind, but I'd rather not rely on trust. This goes moreso for ABI changes with GCC and LLVM, I sure don't want gcrypt to start having problems, because then I won't be able to boot into my system. Perhaps only update on minor revision? Have it package-configurable?
2. How huge of a refactor in nixpkgs in total will this be? I'd imagine you'd need to list all packages that need a refactor and put together a project in the repo so contributers can submits PRs for it.

Overall though, I think it's worth the effort, I love NixOS, but I find the version bump process a little tedious to always do, especially when it can be done automatically.

Ah, something else I'm wondering is will it handle git-based packages? I'd love to see meguca and hydron automatically updated. Which brings another point, will this handle regenerating stuff like node-packages periodically?

And even further now that I think about it, how will failed updates be handled? Retry once a day?
I think only trying once and never trying again would be bad, since say the updater might update meguca first, but not nodePackages: meguca, then it might fail meguca.
