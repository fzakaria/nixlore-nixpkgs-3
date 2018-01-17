From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd cryptsetup bloat: thin-provisioning-tools references boost-dev
Date: Wed, 17 Jan 2018 16:17:33 +0000
Message-ID: <33981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33981
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using cryptsetup in the initrd sucks in the lvm2 dependency which sucks in thin-provisioning which sucks in boost-dev. Investigating the last links shows that thin-provision mentions a .hpp file of boost-dev in its binaries.

$ strings thin_rmap | grep fl2bqzgij4ky6g84q2zfz40ypai4993c
/nix/store/fl2bqzgij4ky6g84q2zfz40ypai4993c-boost-1.66_0-dev/include/boost/smart_ptr/shared_ptr.hpp

Scrubbing this reference should cut the size of my initrd from wooping 77mb to half.

### Steps to reproduce
Build an initrd with luks support

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.13, NixOS, 18.03.git.6e84522 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33981
