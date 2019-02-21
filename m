From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql 11.1 -> 11.2 changes storage dir, breaks applications
Date: Thu, 21 Feb 2019 08:34:17 +0000
Message-ID: <56134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

#55860 updates postgresql_11 from 11.1 to 11.2.
<del>It seems like this includes breaking changes, since neither my Gitea nor my Quassel servers can properly work with 11.2.</del>
When upgrading, the new service is configured to use a different storage directory, because the psqlSchema version was changed: /var/lib/postgresql/11.2/ instead of /var/lib/postgresql/11.1/. This means when upgrading to 11.2, the data is not transferred and applications crash because their databases don't exist anymore.
<del>I'm also confused as to why postgresql_96 has an own package as a minor version, while postgresql 11.x share one package. Shouldn't there be postgresql_111 and postgresql_112 if 11.2 includes breaking changes?</del>

### Steps to reproduce
Rebuild a system with postgresql with the current unstable channel. postgresql 11.1 will be updated to postgresql 11.2, and all databases will not exist with the new versions, applications will crash.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.03.fa82ebc-nixcloud_master (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(pbb): `""`
 - channels(root): `"nixos-19.03pre169895.fa82ebccf66, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56134
