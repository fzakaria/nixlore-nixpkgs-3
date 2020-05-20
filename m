From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pre-commit: 1.21.0 -> 2.4.0
Date: Wed, 20 May 2020 20:49:48 +0000
Message-ID: <88456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88456
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

pre-commit can't install environment for python based hooks because it use module version call: `python -mvirtualenv`

###### Things done

Created a patch that replace `python -mvirtualenv` with `${virtualenv}/bin/virtualenv`, used existing hook-tmpl patch as a guidance. 


###### Problem reproduction

Create .pre-commit-config.yaml

```yaml
repos:
  -   repo: https://gitlab.com/pycqa/flake8
      rev: 3.8.1
      hooks:
      -   id: flake8
```

Run `pre-commit`

```
[INFO] Initializing environment for https://gitlab.com/pycqa/flake8.
[INFO] Once installed this environment will be reused.
[INFO] This may take a few minutes...
An unexpected error has occurred: CalledProcessError: command: ('/nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/bin/python3.7', '-mvirtualenv', '/home/u/.cache/pre-commit/repoxx7im869/py_env-python3.7', '-p', '/nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/bin/python3.7')
return code: 1
expected return code: 0
stdout: (none)
stderr:
    /nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/bin/python3.7: No module named virtualenv

Check the log at /home/u/.cache/pre-commit/pre-commit.log
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88456
base-commit: eb0c4056703bf5752d0c2eca5ba291011ca6b3d6
