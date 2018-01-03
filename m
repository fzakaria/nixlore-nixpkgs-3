From: "kevin-hanselman" <kevin-hanselman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: All python plugins broken
Date: Wed, 03 Jan 2018 04:11:48 +0000
Message-ID: <33366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33366
X-GitHub-Login: kevin-hanselman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In NixOS, netdata fails to start the python script that runs all of its python plugins. This completely breaks all [40+ python plugins](https://github.com/firehol/netdata/tree/master/python.d) netdata provides.

See also: #32059 

### Steps to reproduce

* Enable the netdata service and rebuild the NixOS configuration. 
* Check netdata's log for the failure

    `grep ERROR /var/log/netdata/error.log`

* Notice a line similar to:

    `/nix/store/i0grak2af5vn06x7hmby81n1jjp1mx96-netdata-1.9.0/libexec/netdata/plugins.d/python.d.plugin: line 3: exec: ERROR python IS NOT AVAILABLE IN THIS SYSTEM: not found`

* A visual inspection of the netdata Web UI confirms there are no functioning python plugins.

**Note:** I have already tried adding `python` to the netdata `buildInputs`. This has not seemed to help.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 18.03.git.c98eb9e (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124007.4fe3297686b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33366
