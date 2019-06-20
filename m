From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath8.6 inotebook cannot load jmol
Date: Thu, 20 Jun 2019 11:10:20 +0000
Message-ID: <62736.c503984324@nixpkgs.nixlore.dev>
In-Reply-To: <62736@nixpkgs.nixlore.dev>
References: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736#issuecomment-503984324
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to understand why a distribution overrides the Sage default

Distributions usually aren't using sages build system for several reasons. A few of them are:

- hard to make the build system work properly and interact with the system packages reliably
- would create a very bloated package with lots of duplication (sage having its own version of gcc, python etc. while the user will still have system versions of them installed)
- we would rely on sage to keep dependencies up to date and secure

Its the whole point of a package manager to easily install packages and manage dependencies. It shouldn't be sages job to do that. The sage build system is fine as a sort of "reference implementation" / common ground for sage developers, but shouldn't be the default for end users. If it was my decision, I'd even remove it completely and instead use one of the package managers as the common ground.

Since we do not use the sage build system, we need to provide our own threejs version. That version is expected to be usable by other packages too (the reason for https://trac.sagemath.org/ticket/28007) and is kept up to date (for various reasons: security, features and simple practicality since the node package set is updated automatically).

For compatibility with newer dependencies, we usually backport the appropriate sage tickets to older sage versions. Its usually obvious when to do that (since the sage test suite will fail), its just problematic in this case since visual stuff is hard to test automatically.
