From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyosmium: init at 2.15.3
Date: Thu, 06 Feb 2020 12:25:25 +0000
Message-ID: <79241.c582882549@nixpkgs.nixlore.dev>
In-Reply-To: <79241@nixpkgs.nixlore.dev>
References: <79241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79241#issuecomment-582882549
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This derivation is a Python library (it's placed in `pkgs/development/python-modules/...` and uses `buildPythonPackage`) but nonetheless brings to executables with it:
> 
>     * `pyosmium-get-changes`
> 
>     * `pyosmium-up-to-date`
> 
> 
> Is that intended and acceptable or should they be split out into a separate application derivation?

depends on how it's supposed to be consumed. Some python packages are only meant to be an application (E.g. ansible), while other need to be imported as part of someone else's code. For the latter case, this is the correct approach. The executables that are packaged just mean the authors included some entry points into there package.
