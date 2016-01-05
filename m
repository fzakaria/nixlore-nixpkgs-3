From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Tue, 05 Jan 2016 22:06:46 +0000
Message-ID: <12141.c169148972@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169148972
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if I only knew what's the real issue. So far, I've found the following related setuptools issues
- https://bitbucket.org/pypa/setuptools/issues/462 (zc.recipe.egg)
- https://bitbucket.org/pypa/setuptools/issues/97 (find_packages)

I can add my proposal for 462 as a patch to fix zc.recipe.egg installation https://github.com/datakurre/nixpkgs/commit/6d863bb4daf984e870b9a8b59502e746a370222a

I can also patch find_packages to interpret all directories containing modules under some sub directory as a namespace package: https://github.com/datakurre/nixpkgs/commit/eea32ab9e03c3d0ce3194310fb7a9b6989a05895 (well, should add a test that such directory is empty...)

Yet, I cannot make implicit namespace packages magically importable in Python 2.x. Even the proposed fixes in setuptools have only been for Python >= 3.3. Should I try importlib2? And I must be missing something, because import works for namespace packages in PYTHONPATH (even it doesn't for packages added into sys.path).
