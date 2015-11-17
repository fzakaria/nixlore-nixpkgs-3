From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Tue, 17 Nov 2015 16:10:02 +0000
Message-ID: <11086.c157416062@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-157416062
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written a python script for checking conflicts in the closure, does following output/message make sense:

```
Found duplicated packages for dependency 'requests': 
  requests 2.8.1 (/nix/store/56l5v7n13in432m6gr8qhlxzs1pbmwyd-python2.7-requests-2.8.1/lib/python2.7/site-packages)
  requests 1.2.3 (/nix/store/n8mzyqm706mf9n5pxpyr9z1nqxscgm49-python2.7-requests-1.2.3/lib/python2.7/site-packages)

Package duplicates found in closure, see above. Usually happens if two packages depend on different version of the same dependency.
```
