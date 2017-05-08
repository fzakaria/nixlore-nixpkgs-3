From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GlusterFS python tools all have import errors
Date: Mon, 08 May 2017 19:13:25 +0000
Message-ID: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[root@gluster-cluster-1:~]# gluster-mountbroker 
Traceback (most recent call last):
  File "/run/current-system/sw/bin/gluster-mountbroker", line 5, in <module>
    from gluster.cliutils import (execute, Cmd, node_output_ok,
ImportError: No module named gluster.cliutils

[root@gluster-cluster-1:~]# glusterfind 
Traceback (most recent call last):
  File "/run/current-system/sw/bin/glusterfind", line 14, in <module>
    from glusterfind.main import main
ImportError: No module named glusterfind.main

[root@gluster-cluster-1:~]# gluster-georep-sshkey 
Traceback (most recent call last):
  File "/run/current-system/sw/bin/gluster-georep-sshkey", line 26, in <module>
    from gluster.cliutils import (node_output_ok, execute, execute_in_peers,
ImportError: No module named gluster.cliutils

[root@gluster-cluster-1:~]# gluster-eventsapi 
Traceback (most recent call last):
  File "/run/current-system/sw/bin/gluster-eventsapi", line 22, in <module>
    import requests
ImportError: No module named requests
```
### Steps to reproduce

Install `glusterfs`; I tried this on nixpkgs commit `250c8900`.

## Technical details

I think the problem is that these scripts don't have PYTHONPATH set so that it can import gluster's own Python libs (`gluster.cliutils`) or other required python modules (`requests`).

These scripts got their `#!/usr/bin/env python` replaced by nix, but it points directly to a python interpreter binary in `/nix/store`, not to a wrapper that sets `PYTHONPATH`.

I'm not sure what the correct way to fix it is. Do we need to `wrapProgram --prefix PYTHONPATH` each individual script [around here](https://github.com/NixOS/nixpkgs/blob/16e12a6c42186436f9f06f846a100f907d02d16d/pkgs/tools/filesystems/glusterfs/default.nix#L50)? Or is there a way to do it for all of them?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25620
