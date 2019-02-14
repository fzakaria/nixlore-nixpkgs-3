From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claws-mail vcalendar plugin missing build dependency (libical)
Date: Thu, 14 Feb 2019 16:17:33 +0000
Message-ID: <55768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55768
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

claws-mail package allows for optionally building with vcalendar plugin but the plugin depends on libical which is not available 

### Steps to reproduce
overlay:
```
self: super:
{
  claws-mail = super.claws-mail.override {
    enablePluginVcalendar = true;
  };
}
```
results in
```
...
checking for libical >= 2.0... no
...
checking whether to build vcalendar plugin... no
configure: WARNING: "Plugin vcalendar will not be built; missing libical "
...
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.20, NixOS, 19.03pre169108.36f31600749 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55768
