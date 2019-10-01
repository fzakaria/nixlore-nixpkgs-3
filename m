From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.jenkins-job-builder: 3.0.1 -> 3.0.2
Date: Tue, 01 Oct 2019 14:40:36 +0000
Message-ID: <70057.c537068482@nixpkgs.nixlore.dev>
In-Reply-To: <70057@nixpkgs.nixlore.dev>
References: <70057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70057#issuecomment-537068482
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, that does work:
```
[nix-shell:/home/jon/.cache/nix-review/pr-70057-1]$ ./results/jenkins-job-builder/bin/jenkins-jobs --help
Fatal Python error: initsite: Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/wan80v555576xjj6x4idj1snycax14v0-python2.7-setuptools-41.2.0/lib/python2.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/wan80v555576xjj6x4idj1snycax14v0-python2.7-setuptools-41.2.0/lib/python2.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/swy0p01xr0wyh907d67hkxr1g0kngcpn-python3-3.7.4/lib/python3.7/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/swy0p01xr0wyh907d67hkxr1g0kngcpn-python3-3.7.4/lib/python3.7/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/swy0p01xr0wyh907d67hkxr1g0kngcpn-python3-3.7.4/lib/python3.7/re.py", line 143, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'

[nix-shell:/home/jon/.cache/nix-review/pr-70057-1]$ unset PYTHONPATH

[nix-shell:/home/jon/.cache/nix-review/pr-70057-1]$ ./results/jenkins-job-builder/bin/jenkins-jobs --help
usage: jenkins-jobs [-h] [--conf CONF] [-l LOG_LEVEL] [--ignore-cache]
                    [--flush-cache] [--version] [--allow-empty-variables]
                    [--server SECTION] [--user USER] [--password PASSWORD]
                    {delete,delete-all,get-plugins-info,list,test,update} ...

positional arguments:
...
```
