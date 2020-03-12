From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Thu, 12 Mar 2020 17:01:00 +0000
Message-ID: <66366.c598300532@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-598300532
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR: The executable /tmp/venv/bin/python3.7 is not functioning
ERROR: It thinks sys.prefix is '/nix/store/zjzq4qp81z8qnnnchnkycmsq0impw173-python3-3.7.4' (should be '/tmp/venv')
ERROR: virtualenv is not compatible with this system or executable
```
See https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-598296978 for the explanation.

If we cannot wrap `python`, then we maybe can have a file like `pyvenv.cfg` but with out wrapper arguments. Unfortunately that won't work either because of shebangs and wrappers created already in the builds of the packages that were added to the `withPackages` env.
