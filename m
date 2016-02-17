From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fs: fix to make it work on Python3
Date: Wed, 17 Feb 2016 13:59:28 +0000
Message-ID: <13066.c185216649@nixpkgs.nixlore.dev>
In-Reply-To: <13066@nixpkgs.nixlore.dev>
References: <13066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13066#issuecomment-185216649
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build and install wheels. While the exact steps are slightly different it's basically
`pip setup.py bdist_wheel`
and
`pip install *.whl --no-index --prefix=$out --no-cache`

I have no experience in using six like this, but I saw it is done by adding an argument to `setup()` that 2to3 should be used. Apparently this is being ignored.
