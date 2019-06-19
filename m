From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Breakage due to systemd 242 parsing of \ in ExecStart= & other options
Date: Wed, 19 Jun 2019 19:59:13 +0000
Message-ID: <63533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63533
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It appears that since #61321, which upgraded systemd, systemd has a backwards-incompatible form of option parsing where trailing `\`s now escape empty lines *up until* the next line with text on it. This means that in a unit file like so:

```
[Unit]
After=kubelet-online.service
Before=kube-node-online.target
ConditionPathExists=/var/lib/kubernetes/secrets/ca.pem
ConditionPathExists=/var/lib/kubernetes/secrets/kube-proxy-client.pem
ConditionPathExists=/var/lib/kubernetes/secrets/kube-proxy-client-key.pem
Description=Kubernetes Proxy Service

[Service]
Environment="KUBECONFIG=/nix/store/xai0d9pw3wfy6fk66slf5x8pqild428z-kube-proxy-kubeconfig"
Environment="LOCALE_ARCHIVE=/nix/store/fnr9mys8l5224sqc7vgisgb66s5429f4-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/bw5a40lav31rqhvjc058izbkidn8xgcc-iptables-1.8.3/bin:/nix/store/kli9f92sdhhmvkgshzjlq2l3q52mh5q5-conntrack-tools-1.4.5/bin:/nix/store/k49nnjscfzgyrhbyfhf3pv2dmqiwi22w-kubectl-1.14.3/bin:/nix/store/i4r7xx7sj1bjgvj9p6dv59f1mb329ivw-coreutils-8.31/bin:/nix/store/dbbvnc30cjg8hdy77b2xhvsbwjkn3b8q-findutils-4.6.0/bin:/nix/store/22zkpn538ji8b3382syvs1kd3c34909v-gnugrep-3.3/bin:/nix/store/87wqi5b61fb90kgz95vbiwhdymfnw8q7-gnused-4.7/bin:/nix/store/izi6x20cncdvx742il1f38rycyk8b4wr-systemd-242/bin:/nix/store/bw5a40lav31rqhvjc058izbkidn8xgcc-iptables-1.8.3/sbin:/nix/store/kli9f92sdhhmvkgshzjlq2l3q52mh5q5-conntrack-tools-1.4.5/sbin:/nix/store/k49nnjscfzgyrhbyfhf3pv2dmqiwi22w-kubectl-1.14.3/sbin:/nix/store/i4r7xx7sj1bjgvj9p6dv59f1mb329ivw-coreutils-8.31/sbin:/nix/store/dbbvnc30cjg8hdy77b2xhvsbwjkn3b8q-findutils-4.6.0/sbin:/nix/store/22zkpn538ji8b3382syvs1kd3c34909v-gnugrep-3.3/sbin:/nix/store/87wqi5b61fb90kgz95vbiwhdymfnw8q7-gnused-4.7/sbin:/nix/store/izi6x20cncdvx742il1f38rycyk8b4wr-systemd-242/sbin"
Environment="TZDIR=/nix/store/9lyxln5y04lj5vg7npzvid0f8ampva1s-tzdata-2019a/share/zoneinfo"



ExecStart=/nix/store/gpx46s19nh708bqbia98iw4jcnlqhkbi-kubernetes-1.14.3/bin/kube-proxy \
          --bind-address=0.0.0.0 \
          --cluster-cidr=10.1.0.0/16 \
           \
          --kubeconfig=/nix/store/xai0d9pw3wfy6fk66slf5x8pqild428z-kube-proxy-kubeconfig \
           \
          

ExecStartPre=/nix/store/vbpbg0ry6ingf4s8iyg9y8skil9pnbjv-unit-script-kube-proxy-pre-start
Restart=on-failure
RestartSec=5
Slice=kubernetes.slice
WorkingDirectory=/var/lib/kubernetes
```

The `ExecStartPre=...` line is *included* as part of the `ExecStart=` line. Since kube-proxy does not expect any arguments, this means that kube-proxy fails to start and enters a crash loop.

I see that #63197 has already been made to address this for Kubernetes (although it's incomplete, as I had this issue with `kube-proxy` in this case).

I also had the issue with `earlyoom`, since [the optional lines](https://github.com/NixOS/nixpkgs/blob/9a14ef6f4b329186dd56056a7c5dfc5de9f2df57/nixos/modules/services/system/earlyoom.nix#L102) mean that it can end up having a trailing \\. It is likely that other services may also be affected (silently so, if they do not crash).

### Steps to reproduce

Attempt to use either `earlyoom` or `kube-proxy`, in this case.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09.git.f8731a7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kevin): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63533
