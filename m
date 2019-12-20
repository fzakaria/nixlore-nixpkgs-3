From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django: 1.11.26 -> 1.11.27 (for CVE)
Date: Fri, 20 Dec 2019 00:46:34 +0000
Message-ID: <76045.c567740261@nixpkgs.nixlore.dev>
In-Reply-To: <76045@nixpkgs.nixlore.dev>
References: <76045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76045#issuecomment-567740261
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. `django-jinja` is broken via `tox`, which says:
```
Processing ./tox-3.14.2-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement importlib-metadata<2,>=1.1.0; python_version < "3.8" (from tox==3.14.2) (from versions: none)
ERROR: No matching distribution found for importlib-metadata<2,>=1.1.0; python_version < "3.8" (from tox==3.14.2)
```
But that is true on the base commit and `master` as well.
