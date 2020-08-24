From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Mon, 24 Aug 2020 03:32:20 +0000
Message-ID: <87600.c678885345@nixpkgs.nixlore.dev>
In-Reply-To: <87600@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#issuecomment-678885345
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A new pelican version has been released recently, but for nixos-20.03 this PR is still relevant.
> > @dashmoho would it be ok if I created a backport PR for your patches?
> 
> as long as the new version doesn't introduce any regressions. It's fine to backport package updates (generally patch and minor versions, if the package follows semver)

How do we handle this if upstream has regressions but the package was broken for the whole the release was current?

In this case the latest Pelican releases drops support for Python 2.7, but never worked for nixos-20.03. 

Should we still backport the patch or upgrade to the latest Pelican release?
