From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install Calico on Kubernetes
Date: Mon, 07 Jan 2019 21:31:19 +0000
Message-ID: <53601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53601
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing Calico [for policy only](https://docs.projectcalico.org/v3.4/getting-started/kubernetes/installation/other), to get `NetworkPolicy` support, gives no error but doesn't work.

I believe this is because kubelet doesn't look in `/etc/cni/net.d` by default, which is where Calico puts its config files, and it also [clears /opt/cni/bin](https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/services/cluster/kubernetes/default.nix#L822).

The better solution here is honestly probably to package Calico; I saw that #19023 had an implementation, but it seems to have gotten lost in a force-push.

### Steps to reproduce

Install calico following the above instructions on a flannel-enabled cluster, with flannel enabled in NixOS.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 19.03.git.55dfae9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53601
