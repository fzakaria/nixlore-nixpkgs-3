From: "thequailman" <thequailman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.timesyncd.servers doesn't do anything
Date: Tue, 06 Feb 2018 16:27:52 +0000
Message-ID: <34671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34671
X-GitHub-Login: thequailman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Specifying options via `services.timesyncd.servers` doesn't change /etc/systemd/timesyncd.conf.  Specifying servers in `services.ntp.servers` is the only way.

### Steps to reproduce

```
  services = {
    ntp.servers = [ "10.1.1.1" ]; # Working
    timesyncd.servers = [ "10.1.1.1" ]; # Not working
  };
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2955.76614894f34 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2955.76614894f34"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34671
