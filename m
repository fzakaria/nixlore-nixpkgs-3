From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libselinux Python bindings cannot be imported
Date: Thu, 18 Aug 2016 09:54:00 +0000
Message-ID: <17808.c240677463@nixpkgs.nixlore.dev>
In-Reply-To: <17808@nixpkgs.nixlore.dev>
References: <17808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17808#issuecomment-240677463
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the previous SWIG version used in Nixpks was actually 3.0.7, which works.

I found some relevant discussion:

http://swig.10945.n7.nabble.com/Problem-with-python-bindings-td14827.html

It's some really obscure problem related to Python's import semantics and SWIG. There's some indication in the SWIG manual about a `-relativeimport` option that might help. I'll try it.

http://www.swig.org/Doc3.0/Python.html#Python_absrelimports
