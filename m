From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package naming guidelines contradiction
Date: Fri, 22 Jan 2016 13:18:37 +0000
Message-ID: <12539.c173917984@nixpkgs.nixlore.dev>
In-Reply-To: <12539@nixpkgs.nixlore.dev>
References: <12539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12539#issuecomment-173917984
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti yes, you are right. `git` would be part of the name instead of the version.

It could be clearer that, in the case of checkouts, we want to have added to the name part the type of checkout (git/svn/...) and the version would be a date only.

Proposal:

> - The version part of the name attribute must start with a digit (following a dash) — e.g., "hello-0.3.1rc2".
> - If a package is fetched from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format.  Furthermore, the name part should be appended with the name of the repository type. E.g., "pkgname-git-2014-09-23".
