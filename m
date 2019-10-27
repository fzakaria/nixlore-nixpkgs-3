From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpyc: enable tests
Date: Sun, 27 Oct 2019 18:47:04 +0000
Message-ID: <71003.c546722325@nixpkgs.nixlore.dev>
In-Reply-To: <71003@nixpkgs.nixlore.dev>
References: <71003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71003#issuecomment-546722325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failure for python38 needs to be handled upstream

```
builder for '/nix/store/93x9y6yjv4r3alcwdl5maz43admsx9q7-python3.8-rpyc-4.1.2.drv' failed with exit code 1; last 10 log lines:
      codeobj = _import_codetup(codetup)
    File "/nix/store/c1lv2w2fnmjdcnbl1mdvp2vhfvqrjsg4-python3.8-rpyc-4.1.2/lib/python3.8/site-packages/rpyc/utils/teleportation.py", line 125, in _import_codetup
      return CodeType(argcnt, kwargcnt, nloc, stk, flg, codestr, tuple(consts2), names, varnames, filename, name,
  TypeError: an integer is required (got type bytes)


  ----------------------------------------------------------------------
  Ran 57 tests in 31.582s

  FAILED (SKIP=6, errors=3)
cannot build derivation '/nix/store/w87lwcd2knpja4xxvsg27fld8bqclw4x-env.drv': 2 dependencies couldn't be built
```
