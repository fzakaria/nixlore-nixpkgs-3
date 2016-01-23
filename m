From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: packages require newer setuptools because of environment markers
Date: Sat, 23 Jan 2016 08:25:38 +0000
Message-ID: <12565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12565
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is inevitable. We currently use setuptools 18.2 but it seems we need to upgrade to at least 18.5 since [`ipython` uses `platform_python_implementation`](https://github.com/ipython/ipython/issues/9159) which was added in 18.5. The [latest version](https://pypi.python.org/pypi/setuptools) of setuptools is 19.4.

The last time we tried a newer setuptools, version 18.4, was during the [wheels changes](https://github.com/NixOS/nixpkgs/pull/11086), but that broke many packages.

At this point we can 
- try again a setuptools upgrade
- maintain patches for `ipython` and any other packages that start using such environment markers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12565
