From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Wed, 06 Jan 2016 11:48:13 +0000
Message-ID: <12141.c169306663@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169306663
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar So, finally, I see the the following options:

a) Somehow fix wheel and pip to preserve namespace markers __init__.pys and rely on them instead of .pth files when building and installing package for Python 2.7. This should fix everything to work as before.

b) Do nothing, but recommend wrapping buildout generated files with makeWrapper. 

Obviously, z3c.autoinclude should either be fixed in upstream or patched in nixpkgs. I already have a Python 3 fixed version of that so, maybe I should try to get that merged with find_packages supporting implicit namespace packages.

Fixing find_packages in setuptools to find implicit namespace packages may not be trivial, because upstream would probably want to fix it only for Python >= 3.3. find_packages use-case in z3c.autoinclude is a bit different and affects only Python 2.7.
