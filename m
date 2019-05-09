From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Thu, 09 May 2019 09:41:45 +0000
Message-ID: <61142.c490834376@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-490834376
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant moving towards removal of pythonPackages treewide (in all-packages.nix and in small .nix-files) keeping only python2Packages and python3Packages.

I'm with you on this one, that's exactly the end goal.

> It may be better to do simple s/pythonPackages/python2Packages/ inside every of the affected some-package.nix (instead of callPackage-overriding at call-sites like all-packages.nix)

I disagree, it's too easy to accidentally mismatch `python` and `pythonPackages`, that's why I'm considering to change all
`somePackage = callPackage ./path { pythonPackages = python2Packages; };`
to 
``somePackage = python2Packages.callPackage ./path { };``
so we are _always_ consistent.
