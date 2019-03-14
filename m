From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kazam on Linux throws error on first run
Date: Thu, 14 Mar 2019 19:39:41 +0000
Message-ID: <57660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57660
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running Kazam gives me an error:
```
~ $ nix-env -iA nixpkgs.kazam
installing 'kazam-1.4.5'
these paths will be fetched (1.03 MiB download, 1.68 MiB unpacked):
  /nix/store/isckn9q6sxgxnn9xqiw3vmic0db96ian-kazam-1.4.5
copying path '/nix/store/isckn9q6sxgxnn9xqiw3vmic0db96ian-kazam-1.4.5' from 'https://cache.nixos.org'...
building '/nix/store/69vbx35bq8pn8dhsz5zgr3kxyqk60z2d-user-environment.drv'...
created 2936 symlinks in user environment
~ $ kazam
Traceback (most recent call last):
  File "/nix/store/kiw47xswi1041sbvbgrlfy0xs0zlwyvk-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/importer.py", line 138, in load_module
    introspection_module = get_introspection_module(namespace)
  File "/nix/store/kiw47xswi1041sbvbgrlfy0xs0zlwyvk-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/module.py", line 265, in get_introspection_module
    module = IntrospectionModule(namespace, version)
  File "/nix/store/kiw47xswi1041sbvbgrlfy0xs0zlwyvk-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/module.py", line 117, in __init__
    repository.require(namespace, version)
gi.RepositoryError: Typelib file for namespace 'Pango', version '1.0' not found

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/isckn9q6sxgxnn9xqiw3vmic0db96ian-kazam-1.4.5/bin/..kazam-wrapped-wrapped", line 33, in <module>
    from gi.repository import Gtk
  File "/nix/store/kiw47xswi1041sbvbgrlfy0xs0zlwyvk-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/importer.py", line 140, in load_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'Pango', version '1.0' not found
```
### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57660
