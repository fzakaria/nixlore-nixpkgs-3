From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python ctypes extension fails to build due to purity issues
Date: Tue, 20 Dec 2022 01:25:48 +0000
Message-ID: <56285.c1358710040@nixpkgs.nixlore.dev>
In-Reply-To: <56285@nixpkgs.nixlore.dev>
References: <56285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56285#issuecomment-1358710040
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since updating from 1710ed1f6f8ceb75cf7d1cf55ee0cc21760e1c7a to 04f574a1c0fde90b51bf68198e2297ca4e7cccf4 on `nixos-unstable`, I'm seeing something similar on `aarch64-darwin` while building my otherwise-unchanged home-manager configuration. Still trying to figure out exactly what the cause is.
```console
error: builder for '/nix/store/mbhf127fac9789yis4gjf9rdmrg55rqx-setuptools-44.0.0-sdist.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "bootstrap.py", line 64, in <module>
       >     __name__ == '__main__' and main()
       >   File "bootstrap.py", line 61, in main
       >     run_egg_info()
       >   File "bootstrap.py", line 54, in run_egg_info
       >     subprocess.check_call(cmd)
       >   File "/nix/store/jq89wc0cq3wwj08sfs0m1apfwbk9vvw4-python-2.7.18.5/lib/python2.7/subprocess.py", line 190, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['/nix/store/jq89wc0cq3wwj08sfs0m1apfwbk9vvw4-python-2.7.18.5/bin/python2.7', u'setup.py', u'egg_info']' returned non-zero exit status 1
       For full logs, run 'nix log /nix/store/mbhf127fac9789yis4gjf9rdmrg55rqx-setuptools-44.0.0-sdist.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/p6pjqvsh094522gpljl0lgfl3y5zsmq2-python2.7-bootstrapped-pip-20.3.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7kp1g21k2lxnks3y0i0zccxrxghyvcbx-python2.7-setuptools-44.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gfvrkw5a0h0f604p7gldnd3knl1h6vgy-python-catch-conflicts-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a73q3cis3fn6rp4mza9fc29nagjji5lm-python2.7-pip-20.3.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ffcl7ab68djwq0zgyy6n2qw85rdb2vdd-resholve-0.8.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/75wyjwc75xijhs52sbxvx86cisxafm9p-bats-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g2rnc55qplscfjja3k3iwilvi14qspc7-bash-preexec-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8awvffn3svkacxmds42ml7qbqd51q968-bashrc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dskj0ms2v7phx5hf0w3gmsdhvk8rvzcg-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4v4b4cg6lbfpb0r15pj6dsq56da6lvh8-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r1415psfpyi9p2l3570dkfzvc33qy7xx-activation-cdom.drv' failed to build
```
Full log:
```console
$ nix log /nix/store/mbhf127fac9789yis4gjf9rdmrg55rqx-setuptools-44.0.0-sdist.tar.gz.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/vp039y542nr4qq62lxm7d3sd4piix1fi-setuptools-44.0.0-source
source root is setuptools-44.0.0-source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/0qzs4kq2lvl09k80nf54bl00hd2ylfam-tag-date.patch
patching file setup.cfg
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
adding minimal entry_points
Regenerating egg_info
Traceback (most recent call last):
  File "setup.py", line 9, in <module>
    import setuptools
  File "/private/tmp/nix-build-setuptools-44.0.0-sdist.tar.gz.drv-0/setuptools-44.0.0-source/setuptools/__init__.py", line 20, in <module>
    from setuptools.dist import Distribution, Feature
  File "/private/tmp/nix-build-setuptools-44.0.0-sdist.tar.gz.drv-0/setuptools-44.0.0-source/setuptools/dist.py", line 36, in <module>
    from setuptools import windows_support
  File "/private/tmp/nix-build-setuptools-44.0.0-sdist.tar.gz.drv-0/setuptools-44.0.0-source/setuptools/windows_support.py", line 2, in <module>
    import ctypes
  File "/nix/store/jq89wc0cq3wwj08sfs0m1apfwbk9vvw4-python-2.7.18.5/lib/python2.7/ctypes/__init__.py", line 7, in <module>
    from _ctypes import Union, Structure, Array
ImportError: No module named _ctypes
Traceback (most recent call last):
  File "bootstrap.py", line 64, in <module>
    __name__ == '__main__' and main()
  File "bootstrap.py", line 61, in main
    run_egg_info()
  File "bootstrap.py", line 54, in run_egg_info
    subprocess.check_call(cmd)
  File "/nix/store/jq89wc0cq3wwj08sfs0m1apfwbk9vvw4-python-2.7.18.5/lib/python2.7/subprocess.py", line 190, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/jq89wc0cq3wwj08sfs0m1apfwbk9vvw4-python-2.7.18.5/bin/python2.7', u'setup.py', u'egg_info']' returned non-zero exit status 1
```
