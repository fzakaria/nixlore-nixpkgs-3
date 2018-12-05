From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supplicant service doesn't restart on resume
Date: Wed, 05 Dec 2018 18:31:25 +0000
Message-ID: <51582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51582
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `supplicant` service in NixOS doesn't restart on resume, though the code seems to have the intent that it should.

In particular, see these lines:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/supplicant.nix#L43
```
        # Receive restart event after resume
        partOf = [ "post-resume.target" ];
```

### Steps to reproduce

Configure a supplicant service, sleep and resume laptop, observe that the service has been cleanly shutdown on resume instead of restarted.


## Technical details

The nix expression results in the following unit file for me:

```
After=sys-subsystem-net-devices-wlp4s0.device
Before=network.target
BindsTo=sys-subsystem-net-devices-wlp4s0.device
Description=Supplicant wlp4s0
PartOf=post-resume.target
Wants=network.target
```

There is the following description of "PartOf" in the systemd manual:

```
PartOf=
Configures dependencies similar to Requires=, but limited to stopping and restarting of units. When systemd stops or restarts the units listed here, the action is propagated to this unit. Note that this is a one-way dependency — changes to this unit do not affect the listed units.
```

Given this description, I would guess that the `post-resume.target` is stopping on resume, and that stop gets propagated to `supplicant`, which causes it to stop, instead of restart.

I'm not sure what the right fix is here. Other people seem to have had related issues: https://github.com/NixOS/nixpkgs/issues/19525

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.62, NixOS, 18.09.1446.db561c90ef3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09, nixos-unstable-19.03pre158246.6141939d6e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

cc @bennofs @groxxda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51582
