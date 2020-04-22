From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.8 and virtualenv 16.7.9 don't seem to work together
Date: Wed, 22 Apr 2020 18:45:15 +0000
Message-ID: <85791.c617961269@nixpkgs.nixlore.dev>
In-Reply-To: <85791@nixpkgs.nixlore.dev>
References: <85791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85791#issuecomment-617961269
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicksloan to get you unstuck, please refer to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-consume-python-modules-using-pip-in-a-virtual-environment-like-i-am-used-to-on-other-operating-systems . Should get you started with a valid dev environment.

I generally also have to do:
```
  postShellHook = ''
    # Allow the use of wheels.
    unset SOURCE_DATE_EPOCH

    PYTHONPATH=$PWD/$venvDir/${python.sitePackages}:$PYTHONPATH
  '';
```
for python to pick up the newly installed packages
