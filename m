From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google compute engine image uses wrong MTU for eth0
Date: Sat, 07 Apr 2018 09:24:49 +0000
Message-ID: <38543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38543
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The MTU of the ethernet should be set to 1460 on google cloud platform, but it is set to 1500. For me this has occasionally, but not always caused the ssh terminal to hang when lots of data is being printed, and I assume could be causing other people issues. 

from https://cloud.google.com/compute/docs/troubleshooting/general-tips -
```
The VPC network has a maximum transmission unit (MTU) of 1460 bytes for Linux images 
...
 For custom images, set the MTU to 1460 for custom Linux images and Windows Server images to avoid the increased latency and packet overhead caused by fragmentation.
```

### Steps to reproduce

Create a google compute engine nixos image from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/google-compute-image.nix

observe the mtu on eth0 is 1500.

Set the following:
```networking.interfaces.eth0.mtu = 1460;```  to fix the issue.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38543
