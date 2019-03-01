From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli: doesn't build on master
Date: Fri, 01 Mar 2019 23:48:21 +0000
Message-ID: <56613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56613
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package doesn't build.

### Steps to reproduce
Run:
```
$ nix-build -A awscli
...
installing
/build/awscli-1.16.106/dist /build/awscli-1.16.106
DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
Processing ./awscli-1.16.106-py2.py3-none-any.whl
Requirement already satisfied: colorama<=0.3.9,>=0.2.5 in /nix/store/nhhnh21ppnwn4zgml3r96087w2vjrh81-python2.7-colorama-0.3.9/lib/python2.7/site-packages (from awscli==1.16.106) (0.3.9)
Requirement already satisfied: rsa<=3.5.0,>=3.1.2 in /nix/store/xvhpa6ss1frcjgj60zr8hi4j53rh1fp9-python2.7-rsa-3.4.2/lib/python2.7/site-packages (from awscli==1.16.106) (3.4.2)
Collecting botocore==1.12.96 (from awscli==1.16.106)
  Could not find a version that satisfies the requirement botocore==1.12.96 (from awscli==1.16.106) (from versions: )
No matching distribution found for botocore==1.12.96 (from awscli==1.16.106)
builder for '/nix/store/2mzzzl8wv8yk7w569lzz0ph5qgcnd3yd-awscli-1.16.106.drv' failed with exit code 1
error: build of '/nix/store/2mzzzl8wv8yk7w569lzz0ph5qgcnd3yd-awscli-1.16.106.drv' failed
```
## Technical details
Broken since commits:
- https://github.com/NixOS/nixpkgs/commit/f328c30cfd7c754753775982527325b15afca2a9
- https://github.com/NixOS/nixpkgs/commit/35f4087d6bbf97e52d1580a2d95a37a233262f52

nixpkgs @ 9edb85130841e0e3b18f68564b68398a343cd230

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56613
