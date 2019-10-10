From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpgCard support for encrypted drives does not seem to work
Date: Thu, 10 Oct 2019 15:48:27 +0000
Message-ID: <70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70919
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to use my gpgcard to unlock my encrypted root drive but it can't seem to copy the encrypted pass phrase and public key when it builds the initird

**To Reproduce**


  boot.initrd.luks.gpgSupport = true;
  boot.initrd.luks.devices = [
    {
      name = "root";
      device = "/dev/disk/by-uuid/a3e56c05-51f2-4758-a9ef-20efd6e606f7";
      preLVM = true;
      allowDiscards = true;
      gpgCard = {
      encryptedPass = "/etc/nixos/pass.gpg";
      publicKey = "/etc/nixos/mog.asc";
      };
    }
  ];
and nixos-rebuild switch
```
cp: cannot stat '/etc/nixos/pass.gpg': No such file or directory
builder for '/nix/store/b1iyiqyrl9vn3n254jmx2wwhhkgkgzjq-extra-utils.drv' failed with exit code 1
cannot build derivation '/nix/store/dk7s2iaxy09909jc1s6lk0s2rsvs2mic-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mhdp9y2mvqznxzpm9j5rf5ah6pch9wpk-initrd-linux-5.3.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/244rf8161k028jhm0xzjpqzb5054dls5-nixos-system-ford-19.09.736.9bbad4c6254.drv': 1 dependencies couldn't be built
error: build of '/nix/store/244rf8161k028jhm0xzjpqzb5054dls5-nixos-system-ford-19.09.736.9bbad4c6254.drv' failed
```
**Expected behavior**
that nixos copies these files and inserts them into the initird.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5, NixOS, 19.09.736.9bbad4c6254 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.736.9bbad4c6254, unstable-20.03pre196201.07d4df59626"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70919
