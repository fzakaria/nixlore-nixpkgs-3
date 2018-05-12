From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Sat, 12 May 2018 09:00:32 +0000
Message-ID: <18185.c388541238@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-388541238
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly people are against it because PEP 394 recommends to symlink python to python2 with the rationale being to preserve compatibility with existing python2 script.
But don't we patch shebang to point to a very specific python interpreter already? Also this document is from 2011: python2 EOL now is only 1.5 years away. What do people expect it will happen after this date?

PEP 394 says that *for the time being* the `python` executable should point to the `python2` executable. However, because on Arch `python` points to `python3`, it is also advised that scripts that use `python` in their shebang are made Python 2 *and* 3 compatible.

In the case of Nix we're not so much talking about the executables (the `python` executable in Nixpkgs points to both `python2` and `python3`, with `python2` taking precedence), but more about the *attribute* `python`, and having that point to the `python3` attribute instead of the current `python2` attribute.

I would argue we should do the same as with the shebang but with out attributes: use the `python` attribute for packages that are both 2 and 3 compatible. Then it becomes easy to change at some point. Many did not like this, because it could break their expressions *outside* of Nixpkgs. Fair point.

Last month there was again a discussion on `python-dev` about PEP 394 and whether `python` should always point to `python2`, leading to revision of PEP 394 (https://github.com/python/peps/pull/630). Judging from the discussion I think it is clear now that `python` should *not* and *will* not point to `python3`. 

Based on that, and the earlier resistance, I am fine with not pointing the `python` attribute to `python3`, but instead update *all* occurrences where `python3` can be used. But good luck finding volunteers for doing that.
