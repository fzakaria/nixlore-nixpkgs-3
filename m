From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: Could not install packages due to an EnvironmentError
Date: Wed, 10 Oct 2018 08:00:33 +0000
Message-ID: <48146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48146
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to use the development version of https://github.com/python-cmd2/cmd2 within a nix-shell for my own program.

So in my overlay, I have : 
```
        cmd2 = pythonsuper.cmd2.overrideAttrs (oa: {
          installFlags = [ "--ignore-installed" ];
          nativeBuildInputs = oa.nativeBuildInputs ++ [ super.git ];
          src = super.fetchgit {
            url=https://github.com/python-cmd2/cmd2.git;
            rev = "f38e100fd77f4a136a4883d23b2f4f8b3cd934b7";
            sha256 = "0nc15i1628y66030d0b2g3xriyhxps5v8s9y1d6kx8jp1ccwvyfz";
            leaveDotGit = true;
          };
          doCheck = false;
        });

```

then I run nix-shell with a shell.nix describing my programs etc (works fine with nixpkgs libraries) but with the updated one (overlay + https://github.com/teto/nixpkgs/commit/bbc3cb7d9d7c0456e8c407487a70840c8e2acfe4), I get:
```
building '/nix/store/mr40rcp390wcmrf7s74zw4ib86vvrdmp-python3.6-cmd2-0.9.4.drv'...
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
unpacking sources
unpacking source archive /nix/store/mvl7smgx6ras3905z3b5gf17wngbwjd0-cmd2-f38e100
source root is cmd2-f38e100
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file cmd2-f38e100/.travis.yml
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/cmd2
copying cmd2/pyscript_bridge.py -> build/lib/cmd2
copying cmd2/utils.py -> build/lib/cmd2
copying cmd2/parsing.py -> build/lib/cmd2
copying cmd2/__init__.py -> build/lib/cmd2
copying cmd2/cmd2.py -> build/lib/cmd2
copying cmd2/rl_utils.py -> build/lib/cmd2
copying cmd2/transcript.py -> build/lib/cmd2
copying cmd2/argcomplete_bridge.py -> build/lib/cmd2
copying cmd2/plugin.py -> build/lib/cmd2
copying cmd2/constants.py -> build/lib/cmd2
copying cmd2/clipboard.py -> build/lib/cmd2
copying cmd2/argparse_completer.py -> build/lib/cmd2
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/pyscript_bridge.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/utils.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/parsing.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/__init__.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/cmd2.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/rl_utils.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/transcript.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/argcomplete_bridge.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/plugin.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/constants.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/clipboard.py -> build/bdist.linux-x86_64/wheel/cmd2
copying build/lib/cmd2/argparse_completer.py -> build/bdist.linux-x86_64/wheel/cmd2
running install_egg_info
running egg_info
creating cmd2.egg-info
writing cmd2.egg-info/PKG-INFO
writing dependency_links to cmd2.egg-info/dependency_links.txt
writing requirements to cmd2.egg-info/requires.txt
writing top-level names to cmd2.egg-info/top_level.txt
writing manifest file 'cmd2.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'cmd2.egg-info/SOURCES.txt'
Copying cmd2.egg-info to build/bdist.linux-x86_64/wheel/cmd2-0.1.dev1+gf38e100.d20181010-py3.6.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/cmd2-0.1.dev1+gf38e100.d20181010.dist-info/WHEEL
creating '/build/cmd2-f38e100/dist/cmd2-0.1.dev1+gf38e100.d20181010-py3-none-any.whl' and adding '.' to it
adding 'cmd2/__init__.py'
adding 'cmd2/argcomplete_bridge.py'
adding 'cmd2/argparse_completer.py'
adding 'cmd2/clipboard.py'
adding 'cmd2/cmd2.py'
adding 'cmd2/constants.py'
adding 'cmd2/parsing.py'
adding 'cmd2/plugin.py'
adding 'cmd2/pyscript_bridge.py'
adding 'cmd2/rl_utils.py'
adding 'cmd2/transcript.py'
adding 'cmd2/utils.py'
adding 'cmd2-0.1.dev1+gf38e100.d20181010.dist-info/top_level.txt'
adding 'cmd2-0.1.dev1+gf38e100.d20181010.dist-info/WHEEL'
adding 'cmd2-0.1.dev1+gf38e100.d20181010.dist-info/METADATA'
adding 'cmd2-0.1.dev1+gf38e100.d20181010.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
/nix/store/5pwrr8r3knqq396269nn2n9pxqk4vpwk-python3.6-setuptools_scm-3.1.0/lib/python3.6/site-packages/setuptools_scm/git.py:68: UserWarning: "/build/cmd2-f38e100" is shallow and may cause errors
  warnings.warn('"%s" is shallow and may cause errors' % (wd.path,))
installing
/build/cmd2-f38e100/dist /build/cmd2-f38e100
Processing ./cmd2-0.1.dev1+gf38e100.d20181010-py3-none-any.whl
Requirement already satisfied: pyperclip>=1.5.27 in /nix/store/hl7qkr13f06xam1gwajjchmx6dqdk5i4-python3.6-pyperclip-1.6.4/lib/python3.6/site-packages (from cmd2==0.1.dev1+gf38e100.d20181010) (1.6.4)
Requirement already satisfied: wcwidth; sys_platform != "win32" in /nix/store/sq02y39bfbypvrj3f14szla692mss10l-python3.6-wcwidth-0.1.7/lib/python3.6/site-packages (from cmd2==0.1.dev1+gf38e100.d20181010) (0.1.7)
Requirement already satisfied: attrs>=16.3.0 in /nix/store/5619cn6z6in31b5lj80mxbbbx5c37gq7-python3.6-attrs-18.1.0/lib/python3.6/site-packages (from cmd2==0.1.dev1+gf38e100.d20181010) (18.1.0)
Requirement already satisfied: colorama in /nix/store/8rzhhypii02q3wsr9x49iif6xngnlqyy-python3.6-colorama-0.3.9/lib/python3.6/site-packages (from cmd2==0.1.dev1+gf38e100.d20181010) (0.3.9)
Installing collected packages: cmd2
Successfully installed cmd2-0.1.dev1+gf38e100.d20181010
/build/cmd2-f38e100
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4mqjiacmqr0vby5waz09mijpqnwxfg7b-python3.6-cmd2-0.9.4
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4mqjiacmqr0vby5waz09mijpqnwxfg7b-python3.6-cmd2-0.9.4/lib
patching script interpreter paths in /nix/store/4mqjiacmqr0vby5waz09mijpqnwxfg7b-python3.6-cmd2-0.9.4
checking for references to /build in /nix/store/4mqjiacmqr0vby5waz09mijpqnwxfg7b-python3.6-cmd2-0.9.4...
running install tests
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/cmd2-f38e100, inifile: tox.ini
plugins: mock-1.10.0
collected 585 items

tests/test_acargparse.py ........                                        [  1%]
tests/test_argparse.py ...................                               [  4%]
tests/test_autocompletion.py ....................                        [  8%]
tests/test_bashcompletion.py sssssssssss                                 [  9%]
tests/test_cmd2.py ..................................................... [ 18%]
.......s................................................................ [ 31%]
...............................................................          [ 42%]
tests/test_completion.py ............................................... [ 50%]
...........................                                              [ 54%]
tests/test_parsing.py .................................................. [ 63%]
........................................................................ [ 75%]
.................                                                        [ 78%]
tests/test_plugin.py .............................................       [ 86%]
tests/test_pyscript.py .........................                         [ 90%]
tests/test_transcript.py ..............................                  [ 95%]
tests/test_utils.py ..........................                           [100%]

==================== 573 passed, 12 skipped in 1.88 seconds ====================
pytestcachePhase
Obtaining file:///home/teto/mptcpanalyzer
Requirement already satisfied: stevedore in /nix/store/5227ab470lr6wxww8nqlkhm4qgyxrkyp-python3.6-stevedore-1.29.0/lib/python3.6/site-packages (from mptcpanalyzer==0.2) (1.29.0)
Requirement already satisfied: matplotlib in /nix/store/50zdyl7ggwwhdinzkij42y8qap82gj4j-python3.6-matplotlib-2.2.3/lib/python3.6/site-packages (from mptcpanalyzer==0.2) (2.2.3)
Requirement already satisfied: pandas>=0.23 in /nix/store/dwbmyj025fd7fvr4liifiqzqfv5n3b0v-python3.6-pandas-0.23.4/lib/python3.6/site-packages (from mptcpanalyzer==0.2) (0.23.4)
Collecting cmd2>=0.9 (from mptcpanalyzer==0.2)
  Using cached https://files.pythonhosted.org/packages/4c/72/8d6638256ae3eea143d94239e98c94d68a8453a226a0cf25a0cc306a7dd5/cmd2-0.9.4-py3-none-any.whl
Requirement already satisfied: pbr!=2.1.0,>=2.0.0 in /nix/store/7bvnbjr5b4n8rk77pqnklpy81hwwqjly-python3.6-pbr-4.2.0/lib/python3.6/site-packages (from stevedore->mptcpanalyzer==0.2) (4.2.0)
Requirement already satisfied: six>=1.10.0 in /nix/store/id7387gz6g5qiqccapj84l2fgbia83qw-python3.6-six-1.11.0/lib/python3.6/site-packages (from stevedore->mptcpanalyzer==0.2) (1.11.0)
Requirement already satisfied: python-dateutil>=2.1 in /nix/store/ywssvhg0ff6z6fmhg126gmfvsd2nc139-python3.6-python-dateutil-2.7.3/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2) (2.7.3)
Requirement already satisfied: numpy>=1.7.1 in /nix/store/sd9495xlaspnigapjrb5js161pi3n4ki-python3.6-numpy-1.15.1/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2) (1.15.1)
Requirement already satisfied: kiwisolver>=1.0.1 in /nix/store/k2vqdgf5sla3gdskxjdiz8v1gsz2jglq-python3.6-kiwisolver-1.0.1/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2) (1.0.1)
Requirement already satisfied: cycler>=0.10 in /nix/store/1va44iiq8xfwjapal7cf0s1ll23cl05w-python3.6-cycler-0.10.0/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2) (0.10.0)
Requirement already satisfied: pyparsing!=2.0.4,!=2.1.2,!=2.1.6,>=2.0.1 in /nix/store/i9hkga8y7rbw78131rczri36b1afzn1k-python3.6-pyparsing-2.2.0/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2) (2.2.0)
Requirement already satisfied: pytz in /nix/store/dd5sc16ksh7sh5v69nzsqjdfq9997ysc-python3.6-pytz-2018.5/lib/python3.6/site-packages (from matplotlib->mptcpanalyzer==0.2) (2018.5)
Collecting attrs (from cmd2>=0.9->mptcpanalyzer==0.2)
  Using cached https://files.pythonhosted.org/packages/3a/e1/5f9023cc983f1a628a8c2fd051ad19e76ff7b142a0faf329336f9a62a514/attrs-18.2.0-py2.py3-none-any.whl
Requirement already satisfied: pyperclip>=1.5.27 in /nix/store/hl7qkr13f06xam1gwajjchmx6dqdk5i4-python3.6-pyperclip-1.6.4/lib/python3.6/site-packages (from cmd2>=0.9->mptcpanalyzer==0.2) (1.6.4)
Requirement already satisfied: wcwidth; sys_platform != "win32" in /nix/store/sq02y39bfbypvrj3f14szla692mss10l-python3.6-wcwidth-0.1.7/lib/python3.6/site-packages (from cmd2>=0.9->mptcpanalyzer==0.2) (0.1.7)
Requirement already satisfied: colorama in /nix/store/8rzhhypii02q3wsr9x49iif6xngnlqyy-python3.6-colorama-0.3.9/lib/python3.6/site-packages (from cmd2>=0.9->mptcpanalyzer==0.2) (0.3.9)
Requirement already satisfied: setuptools in /nix/store/5cqb24c2xxxdx49src9vzbrwcr5sv3sw-python3.6-bootstrapped-pip-18.0/lib/python3.6/site-packages (from kiwisolver>=1.0.1->matplotlib->mptcpanalyzer==0.2) (40.2.0)
Installing collected packages: attrs, cmd2, mptcpanalyzer
  Found existing installation: cmd2 0.1.dev1+gf38e100.d20181010
    Uninstalling cmd2-0.1.dev1+gf38e100.d20181010:
Could not install packages due to an EnvironmentError: [Errno 30] Read-only file system: '/nix/store/4mqjiacmqr0vby5waz09mijpqnwxfg7b-python3.6-cmd2-0.9.4/lib/python3.6/site-packages/cmd2-0.1.dev1+gf38e100.d20181010.dist-info/INSTALLER'
```
How can I get rid of the error ?


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 19.03.git.2294a89 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(teto): `"nixos-18.09, nixos-unstable"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48146
