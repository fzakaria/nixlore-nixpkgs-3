From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Mon, 08 Jul 2019 15:50:59 +0000
Message-ID: <64048.c509282657@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-509282657
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if there was a `PYTHON2HOME` vs a `PYTHON3HOME` (or really, it would be nice if we could all just move to python3 and scrub any mention of python2 from existence, but I suppose that's being unreasonable). Given this class of defect is bound to be pervasive, we may want to consider carrying patches to our python interpreters such that they first look for `PYTHONHOME`, and failing that, look for `PYTHON${majorVersion}HOME` after.

I'm not convinced that's a perfect solution, but right now wherever we use a python environment via `PYTHONHOME`, we completely break any python subprocesses from the other major version.

@FRidh, as maintainer of the CPython interpreters, what are your thoughts?
