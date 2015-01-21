From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pew to 0.1.14
Date: Wed, 21 Jan 2015 11:26:19 +0000
Message-ID: <5876.c70821937@nixpkgs.nixlore.dev>
In-Reply-To: <5876@nixpkgs.nixlore.dev>
References: <5876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5876#issuecomment-70821937
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it seems this is incorrectly building pew with pypy2.4.

Basically: pew can work just fine with CPython2.6,2.7,pypy-python2.7,CPython3.3,CPython3.4,pypy-python3.2, but for everything except Python (either CPython or Pypy) under 3.4 (the pypy equivalent doesn't exist yet, but it should be only a matter of time), it needs some backported libraries. So I only packaged it for Pythons >=3.4.

I think that the issue is that pypy doesn't have its `python.majorVersion` correctly set
