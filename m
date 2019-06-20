From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-optimise doesn't run in a container of *any* host
Date: Thu, 20 Jun 2019 16:17:48 +0000
Message-ID: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since #48098, the `nix-optimise` service contains a `ConditionVirtualization` attribute that prevents the service from running inside a containerized installation of NixOS. The rationale for this change, as stated, is that `nix-optimise` should run on a NixOS host and not its containers. However, the `ConditionVirtualization` restriction is too broad, as it disables `nix-optimize` even when running inside a non-NixOS host. Containerization is, after all, an increasingly popular way of sampling less-mainstream Linux distros from inside a more familiar host, and as such NixOS features shouldn't assume that they're being hosted by NixOS whenever they're running in a container.

Is testing the host OS from a module possible? Wrapping the `ConditionVirtualization` in a `mkIf` that does that would satisfy me (just as one example solution—so would other hypothetical solutions that let `nix-optimise` run under non-NixOS hosts).

### Steps to reproduce

* Install NixOS as a container in a non-NixOS host (see #9884 for tips)
* Set `nix.optimise.automatic = true;` in `configuration.nix`
* See that `nix-optimise` doesn't run (`systemctl status nix-optimise`)

#### Workaround

It's a hack, but: `systemd.services.nix-optimise.unitConfig.ConditionVirtualization = pkgs.lib.mkForce null;` will do the trick. (This does still leave an awkward `ConditionVirtualization=` empty entry in the resulting service file, if you bother to check with `systemctl cat nix-optimise`... not that it *really* matters, as far as I can tell, but `mkUnset` from #63553 would be cleaner than `mkForce null`.)

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.5-arch1-2-ARCH, NixOS, 19.03.172927.30a82bba734 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172927.30a82bba734, nixos-unstable-19.09pre173349.07b42ccf2de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63578
