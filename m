From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapped python packages don't propagate their PYTHONPATH
Date: Fri, 10 Mar 2017 09:46:33 +0000
Message-ID: <23676.c285624408@nixpkgs.nixlore.dev>
In-Reply-To: <23676@nixpkgs.nixlore.dev>
References: <23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-285624408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally we used `--prefix PYTHONPATH` in which case child processes do inherit `PYTHONPATH` but when one had several programs with different `PYTHONPATH` calling eachother it caused problems. Therefore, @abbradar proposed using `--set PYTHONPATH` which solved that issue, but I was against it because a) it breaks usage of a Python feature, `PYTHONPATH`, and b) certain applications couldn't be used anymore (like `ipython`). Furthermore, it broke the `installCheckPhase`.

Several days ago I tested another solution where I added a `sitecustomize.py` to the interpreter. That file is automatically loaded by the interpreter and in it I let it check for `NIX_PYTHONPATH` and then add that to `site` or `sys.path`. Then, we could use `--set NIX_PYTHONPATH` without it breaking usage of `PYTHONPATH`. Throughout Nixpkgs we should then use `NIX_PYTHONPATH` instead of `PYTHONPATH`.

---

Instead of `NIX_PYTHONPATH` we could also let it check for a `.pth` file in `/nix/store/<package>/nix/python.pth` where the `pth` file would contain the site-packages of all dependencies.

Also, about not breaking the usage of `PYTHONPATH`. We should take into account the distinction between applications and libraries. In the case of an application, say `borg`, it should work regardless of what we set `PYTHONPATH` or `PYTHONHOME` to in our current environment. But if we have a program that is used in a Python environment for development, like `pytest`, then I would expect it to take into account `PYTHONPATH`.

How do we deal with such issues in Nixpkgs in general?
