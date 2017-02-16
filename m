From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate KDE 4
Date: Thu, 16 Feb 2017 16:18:53 +0000
Message-ID: <15866.c280378273@nixpkgs.nixlore.dev>
In-Reply-To: <15866@nixpkgs.nixlore.dev>
References: <15866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15866#issuecomment-280378273
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc asked me to take a look at this since I'm the maintainer for KDE 5. I hope to tackle this over the weekend. The main problem we have is that all the KDE 4 stuff is unmaintained so there is no person who is responsible to either keep things updated or remove them. I intend to force the issue by:

- removing the unmaintained KDE 4 packages
- removing third-party packages that do not build against the kdelibs4 version provided by KDE 5
- tagging the maintainers of all these packages in a PR, and
- releasing a list of to-be-removed packages to the mailing list.

Hopefully, some person or persons who is losing their favorite package will step forward to maintain it and its dependencies. If nobody does and a user loses their favorite package, that's tough. This is an open source project; we work _with_ each other, not _for_ anyone. Sometimes you have to step up and maintain a package yourself. If nobody steps up, then the packages I will be removing are unmaintained de facto. Outdated, insecure, and unmaintained packages are a drain on our cognitive and computational resources. Nothing of value will be lost by removing them.

Besides, users can always install lost packages from an old release. Since the packages don't receive security updates anyway, this isn't a problem.
