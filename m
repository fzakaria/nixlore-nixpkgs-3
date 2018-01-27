From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deprecated: libibverbs and librdmacm
Date: Sat, 27 Jan 2018 01:53:10 +0000
Message-ID: <34314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34314
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The packages `libibverbs` and `librdmacm` are outdated (https://github.com/NixOS/nixpkgs/issues/33090) and have been replaced by the package `rdma-core` (https://github.com/NixOS/nixpkgs/pull/34093). To update a derivation just replace those two packages by `rdma-core` as a build input.

The following packages depend on `libibverbs` and/or `librdmacm`:
- [x] openmpi (fixed in https://github.com/NixOS/nixpkgs/pull/34093)
- [x] `corosync` (does not find librdmacm in the configure phase when compiled against rdma-core) @wkennington @montag451 
- [x] `samba` (infiniband support seems to be defunct. configure does not check for IB libs and it is not linked against any of the required libs, libibverbs or librdmacm)
- [x] `ceph` (RDMA support was removed from `ceph`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34314
