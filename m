From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Thu, 21 May 2020 10:23:20 +0000
Message-ID: <66366.c632008173@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-632008173
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this bug using `pre-commit`. For python hooks `pre-commit` creates virtualenvs to install them.

This is currently broken when using `pre-commit` from nix:

```
 nix-env -iA nixpkgs.pre-commit
installing 'pre-commit-1.21.0'
[...]
 cat .pre-commit-config.yaml
repos:
- repo: https://github.com/pre-commit/pre-commit-hooks
  rev: v3.0.1
  hooks:
  - id: trailing-whitespace
 pre-commit run -a
[INFO] Installing environment for https://github.com/pre-commit/pre-commit-hooks.
[INFO] Once installed this environment will be reused.
[INFO] This may take a few minutes...
An unexpected error has occurred: CalledProcessError: command: ('/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/bin/python3.7', '-mvirtualenv', '/home/eon/.cache/pre-commit/repoacxaqktt/py_env-python3.7', '-p', '/nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/bin/python3.7')
return code: 1
expected return code: 0
stdout: (none)
stderr:
    /nix/store/vs4vj1yzqj1bkcqkf3b6sxm6jfy1gb4j-python3-3.7.7/bin/python3.7: No module named virtualenv

Check the log at /home/eon/.cache/pre-commit/pre-commit.log
```

Actually the initial problem is that the `python` used to run `pre-commit` has not access to the `virtualenv` module. But if I use a python w/ virtualenv to run `pre-commit` I'm hitting the issue discussed here.

By patching `pre-commit` to use `-mvenv` instead of `-mvirtualenv` it works fine.
