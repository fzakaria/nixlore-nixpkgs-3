From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.19.1 -> 1.20.0; fix build
Date: Fri, 13 Dec 2019 00:10:06 +0000
Message-ID: <75536.c565243930@nixpkgs.nixlore.dev>
In-Reply-To: <75536@nixpkgs.nixlore.dev>
References: <75536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75536#issuecomment-565243930
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would either disable python2, or freeze lxml to <4.4.0 for python2, disabling for python2 would be easier
```
builder for '/nix/store/sc2slb55b18ac0q9x8sina3brla6sf7p-python2.7-aws-adfs-1.20.0.drv' failed with exit code 1; last 10 log lines:
  adding 'aws_adfs-1.20.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/aws-adfs-1.20.0/dist /build/aws-adfs-1.20.0
  DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./aws_adfs-1.20.0-py2-none-any.whl
  ERROR: Could not find a version that satisfies the requirement lxml<4.4.0; python_version < "3.5" (from aws-adfs==1.20.0) (from versions: none)
  ERROR: No matching distribution found for lxml<4.4.0; python_version < "3.5" (from aws-adfs==1.20.0)
```
