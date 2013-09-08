From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sun, 08 Sep 2013 13:36:16 +0000
Message-ID: <792.c24020955@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-24020955
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste: Yes, I know it's non-standard :/  But I think think our current way also confusing:
- Install python (nix-env -i python) and play around
- Hm, I seem to miss a module. Install it: nix-env -i python2.7-jedi
- Restart python only to find that the new module is not available.

I think the reason this is non-standard is that upstream Python developers don't expect users to have more than one Python version installed in a system. Or if you do then it's such an odd situation that the extra overhead of writing custom wrapper scripts or using virtualenv is negligeable. So they don't see the problem with having non-versioned PYTHONPATH variable. Unfortunately, the python2/3 mix is going to continue for quite some time. And I don't see why we have to force users to use the myEnvFun unless they have special needs.

Adding a PYTHON3PATH variable to Python has also been suggested upstream:
http://bugs.python.org/issue2375

And Perl has PERL5LIB (upstream).

Btw, we're using NixOS, that's as far away from "standard" as any linux distro gets. By being non-standard we can do awesome stuff. So I don't think being non-standard is necessarily a bad thing :-)
