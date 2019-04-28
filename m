From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Sun, 28 Apr 2019 08:00:12 +0000
Message-ID: <55812.c487355416@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-487355416
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/FRidh/nixpkgs/tree/manylinux1. I split it into two commits and removed the `buildEnv` part. The Python package might actually need to be moved back to a normal non-Python  package because....well, it's not a Python package.

The question is now, how do you want to use it? If you open e.g. a `nix-shell` with Python packages and this metapackage with libraries, then when `pip` installing a wheel it won't find those libraries during runtime. More is needed for that.
