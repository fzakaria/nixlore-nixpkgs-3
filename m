From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift service doesn't quite work
Date: Sat, 31 Mar 2018 12:44:59 +0000
Message-ID: <38216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38216
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't make redshift work on NixOS. In particular, the `redshift.service` cannot be started.

### Steps to reproduce

I have the following in my `configuration.nix`:

```nix
# ...
{
  services.redshift = {
    enable = true;
    latitude = "52";
    longitude = "85";
  };
}
```

After `nixos-rebuild switch` I see no redshift effect and indeed it looks like it had trouble being loaded:

```
$ systemctl status redshift.service
* redshift.service
    Loaded: error (Reason: Invalid argument)
    Active: inactive (dead)

Mar 31 19:21:48 nixos systemd[1]: redshift.service: Service lack both ExecStart= and ExecStop= setting. Refusing.
```

## Technical details

* system: `x86_64-linux`
* host os: `Lniux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
* multi-user?: `yes`
* sandbox: `no`
* version: `nix-env (Nix) 2.0pre5889_c287d731`
* channels(mark): `"nixpkgs-18.09pre132003.13e74a838db"`
* nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38216
