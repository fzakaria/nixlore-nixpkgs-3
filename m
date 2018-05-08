From: "srl295" <srl295@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtmanager: virt-install depends on file
Date: Tue, 08 May 2018 15:54:49 +0000
Message-ID: <40177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40177
X-GitHub-Login: srl295
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

virt-install depends on /usr/bin/file (`nixpkgs.file`)

### Steps to reproduce

(See comment below)

use virt-install with  `--initrd-inject` injected file

```
Starting install...
Retrieving file linux...
Retrieving file initrd.gz...
ERROR    Failed to file command for rhel4 initrd detection
Traceback (most recent call last):
  File "/usr/share/virt-manager/virtinst/initrdinject.py", line 31, in _rhel4_initrd_inject
    stderr=subprocess.PIPE)
  File "/usr/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/usr/lib/python2.7/subprocess.py", line 1024, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
```

## Technical details

See: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=859071

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(demo): `""`
 - channels(root): `"nixos-18.03.132021.c0c5571ec1a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40177
