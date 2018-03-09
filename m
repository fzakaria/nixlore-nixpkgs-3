From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ceph-mgr dashboard module is missing one or more python dependencies and fails to run
Date: Fri, 09 Mar 2018 09:48:23 +0000
Message-ID: <36622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36622
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
  File "/nix/store/dvii6vvlq00pn6l2zza42ambbdxm9q41-ceph-12.2.2-lib/lib/ceph/mgr/dashboard/__init__.py", line 2, in <module>
    from module import *  # NOQA
  File "/nix/store/dvii6vvlq00pn6l2zza42ambbdxm9q41-ceph-12.2.2-lib/lib/ceph/mgr/dashboard/module.py", line 27, in <module>
    import cherrypy
ImportError: No module named cherrypy
```
### Steps to reproduce
Enable and provision ceph and a mgr daemon.

## Technical details
Ran on a modified nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36622
