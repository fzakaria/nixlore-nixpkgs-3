From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs doc: version convention for pre-releases
Date: Tue, 06 Jun 2017 12:45:19 +0000
Message-ID: <26173.c306474892@nixpkgs.nixlore.dev>
In-Reply-To: <26173@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173#issuecomment-306474892
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh That's not what the manual currently says:
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

And I interpret this part of @bjornfor's message:

> Adding "unstable" to the package name just means that now the package is disassociated from the original package. Why would we want that? I think the version number + optional lowPrio is enough and preferred.

precisely as saying that it isn't a good idea to give different base names to stable and unstable packages (when the two are available) and if the goal is to avoid spurious updates, then `lowPrio` should be used instead.
