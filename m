From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cheroot: fixed tests
Date: Thu, 28 Jun 2018 08:27:59 +0000
Message-ID: <42716.c400955261@nixpkgs.nixlore.dev>
In-Reply-To: <42716@nixpkgs.nixlore.dev>
References: <42716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42716#issuecomment-400955261
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also just patch away `setuptools_scm*` entirely and insert the version ourselves:
```
substituteInPlace setup.py ---replace "use_scm_version=True" "version=${version}" \
  --replace "'setuptools_scm>=1.15.0'," "" \
  --replace "'setuptools_scm_git_archive>=1.0'," ""
```
