From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken GCE webui SSH access
Date: Sun, 08 Apr 2018 21:46:19 +0000
Message-ID: <38621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38621
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GCE webui SSH access is broken in master because of b894dd8b821d74b25911f63762c24024107d9372

### Steps to reproduce

Create a GCE image with nixpkgs/nixos/maintainers/scripts/gce/create-gce.sh
Deploy a VM using it. Try to SSH into it from the Web UI, watch it timeout.

## Technical details

sshd logs show lines like:
Apr 08 19:45:57 nixos-1 sshd[911]: Connection from X.X.X.X port 65080 on Y.Y.Y.Y port 22
Apr 08 19:45:57 nixos-1 sshd[911]: Connection closed by X.X.X.X port 65080 [preauth]

It seems that disabling the SSH key generation prevents the SSH client from identifying the server properly, so that it kills the connection early.

rebuilding with an empty /etc/default/instance_configs.cfg fixes the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38621
