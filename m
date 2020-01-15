From: "myme" <myme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Wed, 15 Jan 2020 09:32:51 +0000
Message-ID: <66366.c574574136@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-574574136
X-GitHub-Login: myme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To circumvent this issue in one of our projects at $WORK, we do the following:

```
shellHook = ''
  # Python wheels
  export SOURCE_DATE_EPOCH="$(date +%s)"

  # https://github.com/NixOS/nixpkgs/issues/66366
  export PYTHONEXECUTABLE=${venv}/bin/python
  export PYTHONPATH=${python}/lib/python3.7/site-packages
'';
```

This is sufficient to resolve the packages included with `python37.withPackages`, as well as satisfying `virtualenv`. Please note that it's not a solution or fix, but a temporary workaround.

Edit: `python` is alias for `python37.withPackages (...)` and `venv` is just the location of the virtualenv on disk.
