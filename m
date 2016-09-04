From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages potentially breaking version parsing
Date: Sun, 04 Sep 2016 08:45:34 +0000
Message-ID: <18162.c244590988@nixpkgs.nixlore.dev>
In-Reply-To: <18162@nixpkgs.nixlore.dev>
References: <18162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18162#issuecomment-244590988
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the manual:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

so `"pkgname-unstable-${version}` with `version = "YYYY-MM-DD"`. `git`, `svn`, etc. should be updated to this format.

With the functions for building Python packages I intend to make the `version` a parameter and let the functions put the name and version together, the reason being that if we automate the updating of packages further the `version`  would be needed for selecting a different version of the package.
