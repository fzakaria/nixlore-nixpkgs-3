From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syntax error in django.core.management.execute_from_command_line
Date: Fri, 21 Dec 2018 16:17:27 +0000
Message-ID: <52633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52633
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ ./manage.py
Traceback (most recent call last):
  File "./manage.py", line 16, in <module>
    execute_from_command_line(sys.argv)
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/core/management/__init__.py", line 364, in execute_from_command_line
    utility.execute()
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/core/management/__init__.py", line 338, in execute
    django.setup()
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/__init__.py", line 27, in setup
    apps.populate(settings.INSTALLED_APPS)
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/apps/registry.py", line 85, in populate
    app_config = AppConfig.create(entry)
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/apps/config.py", line 94, in create
    module = import_module(entry)
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
  File "<frozen importlib._bootstrap>", line 983, in _find_and_load
  File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 728, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/contrib/admin/__init__.py", line 4, in <module>
    from django.contrib.admin.filters import (
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/contrib/admin/filters.py", line 10, in <module>
    from django.contrib.admin.options import IncorrectLookupParameters
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/contrib/admin/options.py", line 13, in <module>
    from django.contrib.admin import helpers, widgets
  File "/nix/store/azcr0w3psmz6wl3qwb09xyb39xd8w5gh-python3-3.7.1-env/lib/python3.7/site-packages/django/contrib/admin/widgets.py", line 152
    '%s=%s' % (k, v) for k, v in params.items(),
    ^
SyntaxError: Generator expression must be parenthesized
```
### Steps to reproduce
1.Add `(python3Full.withPackages(p: with p;[ django      ]))` to `environment.systemPackages`
2. Run `nixos-rebuild switch`
3. Run `./manage.py` in the django project

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.86, NixOS, 19.03pre161883.e85c1f58680 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixpkgs-19.03pre161883.e85c1f58680"`
 - channels(pasquale): `"nixpkgs-19.03pre161883.e85c1f58680"`
 - nixpkgs: `/home/pasquale/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52633
