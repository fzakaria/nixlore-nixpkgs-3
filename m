From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Sat, 21 Feb 2015 13:20:34 +0000
Message-ID: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a 'host' input parameter in parallel to the 'system' input parameter.
The 'host' parameter is needed to indicate whether a system is build for
a bare metal machine, or for the Xen hypervisor, for KVM, as a container,
or, e.g., as a Virtual Box image.
The nixos modules and nixpkgs should use 'host' parameter, e.g., to adjust
boot parameters or to automatically integrate host specific packages.
Also, e.g., the option "boot.isContainer" could/should be ported to the
more general 'host' parameter.

The values used so far are:
bare metal: host = null;
Xen:        host = "xen";
KVM:        host = "kvm";

Proposed values are:
Nspawn:     host = "nspawn"
LXC:        host = "lxc";
XenServer:  host = "xenserver";
docker:     host = "docker";
Virtual Box:host = "virtual_box";

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6497
base-commit: 18ec13d9d2c9c10f9fc9370cb384d5750f8ccf8b
