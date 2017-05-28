From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Sun, 28 May 2017 09:45:54 +0000
Message-ID: <25985.c304503639@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-304503639
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar nice idea, but I think you're missing a couple of cases here.
- sometimes we have to add a wrapper to extend e.g. `PATH`, thereby changing the `sys.argv[0]` of the script. This needs to be done for scripts in both applications and in libraries, and will thereby require either patching with `magicalSedExpression` or `NIX_PROGRAM_NAME`. Then again, when is it we *really* need this. Instead of extending PATH we could require patching the code to point to a program.
- how will this work with a `python.buildEnv`? We set `PYTHONHOME` but again, `sys.argv[0]` is wrong.

A nice test for the latter is `ipython`.
```
$ nix-shell -p 'python3.withPackages(ps: with ps; [ipython])' --pure --run "ipython -c 'import sys; print(sys.argv[0])'"
/nix/store/h1cs1hp2amswdvidl99n7vhmb3lv1v0h-python3.5-ipython-6.0.0/bin/ipython
```
shows that `sys.argv[0]` points to the `ipython` derivation instead of the `env`.

In any case, I think the Python wrapper you suggest here we could have also as a "lightweight" alternative to the current `python.buildEnv`.

About `NIX_PROGRAM_NAME`. Maybe we should call it `NIX_PYTHON_SCRIPT_NAME` for now. To somewhat prevent leaking, we could match the current `sys.argv[0]` to `NIX_PYTHON_SCRIPT_NAME`, requiring that at least a part of the name matches before actually setting `sys.argv[0]`.
