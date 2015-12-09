From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Move packages from all-packages.nix to python-packages.nix
Date: Wed, 09 Dec 2015 18:14:49 +0000
Message-ID: <11567.c163346186@nixpkgs.nixlore.dev>
In-Reply-To: <11567@nixpkgs.nixlore.dev>
References: <11567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11567#issuecomment-163346186
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga 
There are three things which I am doing here:
1. expose all Python packages via `python-packages.nix`
2. rewrite expressions using `buildPythonPackage` when that makes sense
3. move expressions from separate files into `python-packages.nix`

Why is that? Let's discuss each point separately.
1. Packages that are used that don't go via `python-packages.nix` are generally only available for Python 2, and are also by default Python 2. In https://github.com/NixOS/nixpkgs/pull/11389 this caused some weird behavior. A Python 3 version of a package was not building because somehow a Python 2 version got into the environment. This was fixed in https://github.com/NixOS/nixpkgs/commit/6cf4e29c4f33d40c6560e25f38071c3c6a876cbb as cited by @domenkozar . To prevent this behavior, and to actually make packages available for all interpreters and versions, we put the expressions in, or call them from, `python-packages.nix`.
2. This one I think is obvious. It will reduce duplicate work, errors, and so on.
3. Moving the actual expressions can indeed be discussed. While calling them from here is sufficient, as explained in 1), actually moving them is not necessary. However, it can make it easier, because similar expressions are in the same file.
