From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geoclue fails to start "Failed to load configuration file 'etc/geoclue/geoclue.conf'"
Date: Wed, 19 Dec 2018 02:14:20 +0000
Message-ID: <52512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52512
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

geoclue fails to start "Failed to load configuration file 'etc/geoclue/geoclue.conf'"

```
Dec 19 01:49:38 b systemd[1]: Starting Location Lookup Service...
Dec 19 01:49:38 b .geoclue-wrappe[14819]: Failed to load configuration file 'etc/geoclue/geoclue.conf': No such file or directory
Dec 19 01:49:38 b systemd[1]: Started Location Lookup Service.
Dec 19 01:49:58 b .geoclue-wrappe[14819]: soup_message_new: assertion 'uri_string != NULL' failed
Dec 19 01:49:58 b .geoclue-wrappe[14819]: soup_message_set_request: assertion 'SOUP_IS_MESSAGE (msg)' failed
Dec 19 01:49:58 b systemd[1]: geoclue.service: Main process exited, code=killed, status=11/SEGV
Dec 19 01:49:58 b systemd[1]: geoclue.service: Failed with result 'signal'.
```

### Steps to reproduce

enabling geoclue2 vai ` services.localtime.enable = true;`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(null): `"nixos-19.03pre162412.6449501902c"`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52512
