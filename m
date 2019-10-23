From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samsung M2070 still not working
Date: Wed, 23 Oct 2019 13:38:46 +0000
Message-ID: <71815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71815
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
@tohl
Even with the following in `configuration.nix`:
```
{config,pkgs,...}:{
  imports=[
    <nixpkgs/pkgs/misc/cups/drivers/samsung/1.00.36/module.nix>
  ];
  services.printing.enable=true;
  hardware.sane.enable=true;
  services.samsung-unified-linux-driver_1_00_36.enable=true;
}
```
scanning still doesn't work and `scanimage -L` still doesn't give me any scanner

**To Reproduce**
Steps to reproduce the behavior:
1. Add the above to `configuration.nix`
2. `nixos-rebuild switch`
3. `scanimage -L`

**Expected behavior**
`scanimage -L` recognize the Samsung M2070 as scanner

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.20, NixOS, 20.03pre197685.f35f0880f2c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20190922_382aa05`
 - channels(root): `"nixos-20.03pre197685.f35f0880f2c"`
 - channels(paki): `"nixos-20.03pre196201.07d4df59626"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.samsung-unified-linux-driver_1_00_36
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71815
