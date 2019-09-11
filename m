From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Wed, 11 Sep 2019 13:15:07 +0000
Message-ID: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`DBUS_SESSION_BUS_ADDRESS` is weird!

```
❯ systemctl --user show-environment -l | grep DBUS
DBUS_SESSION_BUS_ADDRESS=$'unix:abstract=/tmp/dbus-GA2IKiC52i,guid=bffe67fa0b24050935ab98585d78ef9c;unix:abstract=/tmp/dbus-kPD3JS7CAD,guid=f9857fcf07334966151d82cc5d78ef9c'
```

Since #67363 (ccd8421dc9da745c2d44013e8f9eccd78cdf5bdc specifically), when I log in with LightDM, my `DBUS_SESSION_BUS_ADDRESS` appears to have more than one address, which breaks at least taffybar (though I suppose this might be a broken application if this is an acceptable value for the var.)

I don't know that LightDM is the culprit and suspect not, but that's what I tested with.

**To Reproduce**
1. Log in with your DM (possibly specifically with LightDM)
2. `systemctl --user show-environment -l | grep DBUS`

**Expected behavior**
One address is in the var

**Metadata**
```
❯ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.13, NixOS, 19.09.git.e19054a (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `""`
 - channels(sarah): `""`
 - nixpkgs: `/home/sarah/src/nixpkgs`
```

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68498
