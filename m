From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Tue, 12 Nov 2019 13:01:35 +0000
Message-ID: <66366.c552883545@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-552883545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed a regression. 

At some point `NIX_PYTHONPATH` was introduced to replace `PYTHONHOME` in `python.buildEnv`/`python.withPackages` (https://github.com/NixOS/nixpkgs/pull/64634). This was done so users could set `PYTHONHOME` themselves. Programs often use `sys.executable` to determine the location of the interpreter, so `NIX_PYTHONEXECUTABLE` was introduced that would set `sys.executable` to the location of the interpreter in the `python.buildEnv` (https://github.com/NixOS/nixpkgs/pull/65454).

When creating a virtual environment, `virtualenv` will copy the Python executable which, when using `python.buildEnv`, will be a wrapper script.

What can be done about this? Well, the main reason for introducing `NIX_PYTHONPATH` was that users could still use `PYTHONHOME` and add the same time unset it so it would not leak. 

Actually, we can still do that without `PYTHONHOME`. If we remove `NIX_PYTHONPATH` and `NIX_PYTHONEXECUTABLE` and use instead `PYTHONHOME` and say `NIX_PYTHONHOME_UNSET` where the latter would be used to control whether `PYTHONHOME` should be unset (by default on), then we achieve the same, however, without regressions. Users that want to use virtualenv, would then create a Nix env first using
```
python3.buildEnv {
  allowPythonHome = true;
}
```
When true, in the wrapper it would check if `PYTHONHOME` was set and use that, and otherwise use the Nix-generated value. In `sitecustomize.py` it would unset `PYTHONHOME` in case `allowPythonHome = false;`.

cc @abbradar
