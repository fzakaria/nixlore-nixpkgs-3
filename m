From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redshift doesn't work with geoclue location provider
Date: Mon, 03 Sep 2018 15:55:54 +0000
Message-ID: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`redshift` fails like this:
```
Sep 01 02:15:22 akita systemd[1046]: Started Redshift colour temperature adjuster.
Sep 01 02:15:22 akita redshift[9947]: Waiting for initial location to become available...
Sep 01 02:15:22 akita redshift[9947]: Unable to start GeoClue client: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Agent r>
Sep 01 02:15:22 akita redshift[9947]: Access to the current location was denied by GeoClue!
Sep 01 02:15:22 akita redshift[9947]: Make sure that location services are enabled and that Redshift is permitted
Sep 01 02:15:22 akita redshift[9947]: to use location services. See https://github.com/jonls/redshift#faq for more
Sep 01 02:15:22 akita redshift[9947]: information.
Sep 01 02:15:22 akita redshift[9947]: Unable to get location from provider.
Sep 01 02:15:22 akita systemd[1046]: redshift.service: Main process exited, code=exited, status=1/FAILURE
```

### Steps to reproduce


```
redshift = {
  enable = true;
  provider = "geoclue2";
};
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(sean): `""`
 - channels(root): `"nixos-18.09pre150708.083220867c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45994
