From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.samba.syncPasswordsByPam broken because pam_smbpass.so doesn't exist
Date: Wed, 23 Jan 2019 05:24:43 +0000
Message-ID: <54492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54492
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to enable syncing Unix passwords to Samba via PAM using the `services.samba.syncPasswordsByPam` option. However, I see a bunch of errors in the logs because the library PAM is looking for, `pam_smbpass.so`, doesn't exist.

```
Jan 22 21:22:50 knuth sudo[32758]: PAM unable to dlopen(/nix/store/ib5shcyxd5bhyj9p2s0iyf4lc0pc0nxl-samba-4.7.10/lib/security/pam_smbpass.so): /nix/store/ib5shcyxd5bhyj9p2s0iyf4lc0pc0nxl-samba-4.7.10/lib/security/pam_smbpass.so: cannot open shared object file: No such file or directory
Jan 22 21:22:50 knuth sudo[32758]: PAM adding faulty module: /nix/store/ib5shcyxd5bhyj9p2s0iyf4lc0pc0nxl-samba-4.7.10/lib/security/pam_smbpass.so
```

### Steps to reproduce

Use the following config:

```
cfg.services.samba = {
  enable = true;
  syncPasswordsByPam = true;
};
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.85, NixOS, 19.03pre166987.bc41317e243 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(USER): `"nixpkgs-19.03pre166683.088cb13aee0"`
 - channels(root): `"nixos-19.03pre166987.bc41317e243, nixos-unstable-19.03pre161545.7c73f53d836"`
 - nixpkgs: `/home/USER/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54492
