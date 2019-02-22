From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using pandas-master
Date: Fri, 22 Feb 2019 08:22:37 +0000
Message-ID: <56183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56183
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Note: I found a solution while writing the issue but it might be useful for my future short-term memory self

I've tried using new features in latest pandas but it is buggy so I wanted to use pandas master. I added this to my overlay (the installCheckPhase was necessary)
```
        pandas = pythonsuper.pandas.overridePythonAttrs (oa: {
          src = super.fetchFromGitHub {
            owner = "pandas-dev";
            repo = "pandas";
            rev = "9c0f6a8d703b6bee48918f2c5d16418a7ff736e3";
            sha256 = "0czdfn82sp2mnw46n90xkfvfk7r0zgfyhfk0npnglp1jpfndpj3i";
          };
          doCheck = false;
          installCheckPhase = false;
        });
```
and then I try to run my python program in develop mode it tries to build a wheel I am not sure why or how I could prevent that. I believe it fails to detect the version number "Uninstalling pandas-0+unknown" which triggers building pandas. Building python3Packages.pandas works fine otherwise.
```
nix-shell                                                                                                                                                                                                                                     
Obtaining file:///home/teto/mptcpanalyzer
Requirement already satisfied: stevedore in /nix/store/rmffbq7df1vl8qhan31sz2h9avqqb9gc-python3.7-stevedore-1.30.0/lib/python3.7/site-packages (from mptcpanalyzer==0.3) (1.30.0)
Requirement already satisfied: matplotlib in /nix/store/xpisqg21x8mx99rgzll7zpqb7hwvx5za-python3.7-matplotlib-3.0.2/lib/python3.7/site-packages (from mptcpanalyzer==0.3) (3.0.2)
Collecting pandas>=0.24 (from mptcpanalyzer==0.3)
  Using cached https://files.pythonhosted.org/packages/81/fd/b1f17f7dc914047cd1df9d6813b944ee446973baafe8106e4458bfb68884/pandas-0.24.1.tar.gz
Requirement already satisfied: cmd2>=0.9 in /nix/store/bnpm69lcyhqqilamd5dvsqjzz3g6nrlg-python3.7-cmd2-0.9.7/lib/python3.7/site-packages (from mptcpanalyzer==0.3) (0.9.7)
Requirement already satisfied: pbr!=2.1.0,>=2.0.0 in /nix/store/dibk84lrmmc4vr67xjmq37icvk81vazs-python3.7-pbr-5.1.1/lib/python3.7/site-packages (from stevedore->mptcpanalyzer==0.3) (5.1.1)
Requirement already satisfied: six>=1.10.0 in /nix/store/3inl7k3xg5a96x3abb48wlplbi4swd2w-python3.7-six-1.11.0/lib/python3.7/site-packages (from stevedore->mptcpanalyzer==0.3) (1.11.0)
Requirement already satisfied: numpy>=1.10.0 in /nix/store/rirgscxdd9r8kgady8ilgpv6r7yvk388-python3.7-numpy-1.16.0/lib/python3.7/site-packages (from matplotlib->mptcpanalyzer==0.3) (1.16.0)
Requirement already satisfied: python-dateutil>=2.1 in /nix/store/s7ci420hazpqk0vwbmg1xa092b8g1pg2-python3.7-python-dateutil-2.7.5/lib/python3.7/site-packages (from matplotlib->mptcpanalyzer==0.3) (2.7.5)
Requirement already satisfied: cycler>=0.10 in /nix/store/8wi337ls1s1cqrvvc9sns6jzq5ixxdbn-python3.7-cycler-0.10.0/lib/python3.7/site-packages (from matplotlib->mptcpanalyzer==0.3) (0.10.0)
Requirement already satisfied: pyparsing!=2.0.4,!=2.1.2,!=2.1.6,>=2.0.1 in /nix/store/5d62kzl1f8dpnark7ymbyl8j3r9icp0i-python3.7-pyparsing-2.3.1/lib/python3.7/site-packages (from matplotlib->mptcpanalyzer==0.3) (2.3.1)
Requirement already satisfied: kiwisolver>=1.0.1 in /nix/store/dlqhj2kb02r9scf5ds98wjgqhmm916ii-python3.7-kiwisolver-1.0.1/lib/python3.7/site-packages (from matplotlib->mptcpanalyzer==0.3) (1.0.1)
Requirement already satisfied: pytz>=2011k in /nix/store/dxqq0xirhkva3f8d1asywp1v51pbw6v9-python3.7-pytz-2018.7/lib/python3.7/site-packages (from pandas>=0.24->mptcpanalyzer==0.3) (2018.7)
Requirement already satisfied: wcwidth>=0.1.7 in /nix/store/ibzm8r4vs5x50anfvd4pzica3wjsrav4-python3.7-wcwidth-0.1.7/lib/python3.7/site-packages (from cmd2>=0.9->mptcpanalyzer==0.3) (0.1.7)
Requirement already satisfied: pyperclip>=1.5.27 in /nix/store/zmzhwxjvykxd2mkgi2y97mh8cnisbq3z-python3.7-pyperclip-1.7.0/lib/python3.7/site-packages (from cmd2>=0.9->mptcpanalyzer==0.3) (1.7.0)
Requirement already satisfied: attrs>=16.3.0 in /nix/store/gi86czw9b3a3qzn0d97b36sdad1gddi6-python3.7-attrs-18.2.0/lib/python3.7/site-packages (from cmd2>=0.9->mptcpanalyzer==0.3) (18.2.0)
Requirement already satisfied: colorama in /nix/store/6wm8vng3vdj2g2x2qd9nwj77rlx1p5qm-python3.7-colorama-0.4.1/lib/python3.7/site-packages (from cmd2>=0.9->mptcpanalyzer==0.3) (0.4.1)
Requirement already satisfied: setuptools in /nix/store/j2mh81d4plvd76lbr688iyzxvz76pfk9-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages (from kiwisolver>=1.0.1->matplotlib->mptcpanalyzer==0.3) (40.6.3)
Building wheels for collected packages: pandas
  Running setup.py bdist_wheel for pandas ... error
  Complete output from command /nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/bin/python3.7 -u -c "import setuptools, tokenize;__file__='/run/user/1000/pip-install-q6ntg_d3/pandas/setup.py';f=getattr(tokenize, 'open', open)(__file__);code=f.read().replace('\r\n', '\n');f.close();exec(compile(code, __file__, 'exec'))" bdist_wheel -d /run/user/1000/pip-wheel-vtpg2g2z --python-tag cp37:
  running bdist_wheel
  running build
  running build_py
  creating build
  creating build/lib.linux-x86_64-3.7
  creating build/lib.linux-x86_64-3.7/pandas
...
...
...
  warning: no previously-included files matching '*~' found anywhere in distribution
  warning: no previously-included files matching '.DS_Store' found anywhere in distribution
  warning: no previously-included files matching '.git*' found anywhere in distribution
  warning: no previously-included files matching '#*' found anywhere in distribution
  writing manifest file 'pandas.egg-info/SOURCES.txt'
  Copying pandas.egg-info to build/bdist.linux-x86_64/wheel/pandas-0.24.1-py3.7.egg-info
  running install_scripts
  adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
  creating build/bdist.linux-x86_64/wheel/pandas-0.24.1.dist-info/WHEEL
  creating '/run/user/1000/pip-wheel-vtpg2g2z/pandas-0.24.1-cp37-cp37m-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "/run/user/1000/pip-install-q6ntg_d3/pandas/setup.py", line 743, in <module>
      **setuptools_kwargs)
    File "/nix/store/j2mh81d4plvd76lbr688iyzxvz76pfk9-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages/setuptools/__init__.py", line 143, in setup
      return distutils.core.setup(**attrs)
    File "/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/lib/python3.7/distutils/core.py", line 148, in setup
      dist.run_commands()
    File "/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/lib/python3.7/distutils/dist.py", line 966, in run_commands
      self.run_command(cmd)
    File "/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/lib/python3.7/distutils/dist.py", line 985, in run_command
      cmd_obj.run()
    File "/nix/store/j2mh81d4plvd76lbr688iyzxvz76pfk9-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages/wheel/bdist_wheel.py", line 250, in run
      wf.write_files(archive_root)
    File "/nix/store/j2mh81d4plvd76lbr688iyzxvz76pfk9-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages/wheel/wheelfile.py", line 122, in write_files
      self.write(path, arcname)
    File "/nix/store/j2mh81d4plvd76lbr688iyzxvz76pfk9-python3.7-bootstrapped-pip-18.1/lib/python3.7/site-packages/wheel/wheelfile.py", line 133, in write
      zinfo = ZipInfo(arcname or filename, date_time=get_zipinfo_datetime(st.st_mtime))
    File "/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/lib/python3.7/zipfile.py", line 357, in __init__
      raise ValueError('ZIP does not support timestamps before 1980')
  ValueError: ZIP does not support timestamps before 1980
  
  ----------------------------------------
  Failed building wheel for pandas
  Running setup.py clean for pandas
Failed to build pandas
Installing collected packages: pandas, mptcpanalyzer
  Found existing installation: pandas 0+unknown
    Uninstalling pandas-0+unknown:
Could not install packages due to an EnvironmentError: [Errno 30] Read-only file system: '/nix/store/xn0740s9fgaxhzxfq7s6al6ymfy0r2vz-python3.7-pandas-0.24.1/lib/python3.7/site-packages/pandas-0+unknown.dist-info/AUTHORS.md'

```
### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56183
