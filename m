From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmTools can't build CentOS RPMs of current Nix for want of sufficiently recent GCC
Date: Wed, 20 Dec 2017 15:41:12 +0000
Message-ID: <32900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32900
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The nice stuff we have for building RPMs of Nix using Nix doesn't work on any current version of CentOS/RHEL because the versions of GCC they ship with are too old. But there are [repositories in which we can find newer versions of GCC for CentOS/RHEL 6 and 7](https://www.softwarecollections.org/en/about/) which have a high degree of community support (the repos are mirrored in the CentOS Vault. We also have the capacity to add those repositories to the VMs used for building Nix (see below).

(There are likely some additional quirks to deal with because in this case they get installed somewhere under `/opt` and are not placed on the PATH.)

## Technical details
@FRidh Thanks for [taking a closer look](https://github.com/NixOS/nixpkgs/issues/32320#issuecomment-352738771) at the `vmTools` source! I wish I had looked more carefully, months ago. :-(

The good news is that EPEL was always the wrong repository for newer GCC on CentOS 7 anyway; what we want is something like [Developer Toolset 7](https://www.softwarecollections.org/en/scls/rhscl/devtoolset-7/). As you can see in the instructions there, it doesn't add the new GCC binaries to the PATH by default, but provides an activation script which can be sourced to do so.

I think [this](http://vault.centos.org/7.4.1708/sclo/Source/rh/repodata/) or [this](http://mirror.centos.org/centos/7.4.1708/sclo/x86_64/rh/repodata/) is where we can find the metadata files we want.

@bhipple you probably want in on this discussion :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32900
