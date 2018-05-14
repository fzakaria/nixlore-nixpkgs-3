From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smbldaptools package is trying to look for configuration files within /nix/store
Date: Mon, 14 May 2018 14:58:46 +0000
Message-ID: <40504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40504
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've installed `smbldaptools` by adding them into `configuration.nix`.

Now when I'm trying to invoke them I'm getting a weird error message:
```
[root@central:/etc/nixos]# smbldap-populate
Unable to open /nix/store/mrfpnr5lfh93csz8yz92crds1vp20hm7-smbldap-tools-0.9.11/etc/smbldap-tools/smbldap.conf for reading !
Compilation failed in require at /nix/store/mrfpnr5lfh93csz8yz92crds1vp20hm7-smbldap-tools-0.9.11/sbin/.smbldap-populate-wrapped line 30.
BEGIN failed--compilation aborted at /nix/store/mrfpnr5lfh93csz8yz92crds1vp20hm7-smbldap-tools-0.9.11/sbin/.smbldap-populate-wrapped line 30.
```

So, these paths are hardcoded and cannot be modified. I'm not sure what is the "right approach" of doing things in this situation but seems like the only thing I can do is to edit config files in-place, at their `/nix/store` locations. Is that ok?..

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132304.45cd6090d9a (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132304.45cd6090d9a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40504
