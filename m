From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythondialog: init at 3.4.0
Date: Tue, 05 Nov 2019 22:24:06 +0000
Message-ID: <68636.c550050381@nixpkgs.nixlore.dev>
In-Reply-To: <68636@nixpkgs.nixlore.dev>
References: <68636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68636#issuecomment-550050381
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbrgm although this goes against what @lschuermann said, in general, if you have a python2 and a python3 package, you should have an expression for each of them. 

example:
```
  pandas = if isPy3k then
    callPackage ../development/python-modules/pandas { }
  else
    callPackage ../development/python-modules/pandas/2.nix { };
```

although this may seem more repetitive and violates DRY principle, the package's don't have to share the same release cycle and python2 will likely be unmaintained in the coming months.

please change it so that top-level/python-modules.nix looks like:
```
  pythondialog = callPackage ../development/python-modules/pythondialog {};

  python2-pythondialog = callPackage ../development/python-modules/python2-pythondialog {};
```

and move the disabled logic into the expression E.g `disabled = isPy3k;`
