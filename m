From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weboob: fix build
Date: Thu, 14 Mar 2019 10:52:24 +0000
Message-ID: <57555.c472800821@nixpkgs.nixlore.dev>
In-Reply-To: <57555@nixpkgs.nixlore.dev>
References: <57555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57555#issuecomment-472800821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by conditionally overriding from python-packages.nix?

We can either an extra `old.nix` and call this for Python 2 or, to follow DRY, use something like
```
google_api_python_client = let
  google_api_python_client = callPackage ...
in if isPy3k then google_api_python_client else
  google_api_python_client.overridePythonAttrs { ... };
```
