From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen-bridge.service fails sometimes
Date: Tue, 25 Oct 2016 07:13:07 +0000
Message-ID: <19849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19849
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When booting a Xen dom0, xen-bridge.service fails sometimes.
### Steps to reproduce

Start with a NixOS host with Xen dom0 enabled using the following option in `/etc/nixos/configuration.nix`.

```
virtualisation.xen.enable = true;
```

The host may itself be in a VM, for example one of Virtualbox.

Booting leads to the xen-bridge.service not starting correctly roughly once every 4 boots, and yielding the following error message.

```
xen-bridge-pre-start[759]: Another app is currently holding the xtables lock. Perhaps you want to use the -w option?
```
### Analysis

The likely reason for the failure is iptables trying to update the netfilter tables, while another script is modifying them at the same time.

I believe that it can be fixed by adding the `-w` flag to the iptables calls, as suggested by the error message. Will submit a PR.
## Technical details
- System: `17.03.git.6a2fd22 (Gorilla)`
- Nix version: `nix-env (Nix) 1.11.4`
- Nixpkgs version: `"17.03.git.6a2fd22M"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19849
