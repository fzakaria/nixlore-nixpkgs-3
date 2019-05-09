From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Thu, 09 May 2019 11:24:04 +0000
Message-ID: <61142.c490863950@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-490863950
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree, it's too easy to accidentally mismatch `python` and `pythonPackages`, that's why I'm considering to change all
> `somePackage = callPackage ./path { pythonPackages = python2Packages; };`
> to
> `somePackage = python2Packages.callPackage ./path { };`
> so we are _always_ consistent.

That seems very ad hoc to me. Just because a package uses python doesn't mean I should have to use `pythonPackages.callPackage` to call it. I mean, suppose a package uses both Python and Perl, should I use `pythonPackages.callPackage` or `perlPackages.callPackage` to instantiate it? This doesn't look like a composable mechanism.
