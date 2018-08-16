From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Thu, 16 Aug 2018 16:53:46 +0000
Message-ID: <45075.c413613021@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-413613021
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superm1 This is the log output when running `sudo fwupdmgr update`:

```
Aug 16 09:51:45 curie fwupd[1585]: 16:51:45:0142 Fu  Called GetDevices()
Aug 16 09:51:45 curie fwupd[1585]: 16:51:45:0143 Fu  Called GetUpgrades(444a229da2b21bc0d24faf814d1c58c5bff3315f)
Aug 16 09:51:45 curie fwupd[1585]: 16:51:45:0143 Fu  firmware archive contained no signature
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0789 Fu  Called GetDevices()
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0790 Fu  Called GetUpgrades(444a229da2b21bc0d24faf814d1c58c5bff3315f)
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0790 Fu  firmware archive contained no signature
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0791 Fu  Called GetRemotes()
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0821 Fu  Called Install(444a229da2b21bc0d24faf814d1c58c5bff3315f,7)
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0821 Fu  got option reason
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0821 Fu  got option filename
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0823 Fu  Emitting PropertyChanged('Status'='decompressing')
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0846 Fu  processing folder: 1/1
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0846 Fu  processing file: firmware.metainfo.xml
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0846 Fu  processing release: 0.1.37
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0865 Fu  processing file: firmware.bin
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0865 Fu  processing file: README.txt
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0865 Fu  processing file: firmware.bin.asc
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0889 Fu  Emitting PropertyChanged('Status'='idle')
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0890 Fu  Emitting PropertyChanged('Status'='idle')
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0921 Fu  Using keyring at /var/lib/fwupd/gnupg
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0925 Fu  Adding GnuPG public key /nix/store/89w6y6kaimpdb86vs116dgkprgrvz3gj-fwupd-1.1.0/etc/pki/fwupd/GPG-KEY-Hughski-Limited
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0932 Fu  importing key 7E5439F64986F7A9E973809BAD8A528FEC44881E [0] Success
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0933 Fu  Adding GnuPG public key /nix/store/89w6y6kaimpdb86vs116dgkprgrvz3gj-fwupd-1.1.0/etc/pki/fwupd/GPG-KEY-Linux-Foundation-Firmware
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0939 Fu  importing key F2F0325648E1AE4956710198C6361787A0A849E1 [0] Success
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0939 Fu  Adding GnuPG public key /nix/store/89w6y6kaimpdb86vs116dgkprgrvz3gj-fwupd-1.1.0/etc/pki/fwupd/GPG-KEY-Linux-Vendor-Firmware-Service
Aug 16 09:51:51 curie fwupd[1585]: 16:51:51:0944 Fu  importing key 3FC6B804410ED0840D8F2F9748A6D80E4538BAC2 [0] Success
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0015 Fu  returned signature fingerprint 3FC6B804410ED0840D8F2F9748A6D80E4538BAC2
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0015 Fu  marking payload as trusted
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0015 Fu  Emitting PropertyChanged('Status'='waiting-for-auth')
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0016 Fu  Emitting PropertyChanged('Status'='idle')
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0016 Fu  performing update_prepare() on upower
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0027 Fu  FuHistory: remove device 20F9CTO1WW System Firmware [444a229da2b21bc0d24faf814d1c58c5bff3315f]
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0039 Fu  FuHistory: add device 20F9CTO1WW System Firmware [444a229da2b21bc0d24faf814d1c58c5bff3315f]
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0051 Fu  FuHistory: trying to open database '/var/lib/fwupd/pending.db'
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  FuHistory: got schema version of 2
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  FuHistory: get device
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  FuHistory: got sql result 444a229da2b21bc0d24faf814d1c58c5bff3315f
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Uefi Performing UEFI capsule update
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  Emitting PropertyChanged('Status'='scheduling')
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  Emitting PropertyChanged('Status'='scheduling')
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Uefi failed to upload UEFI UX capsule text: BGRT is not supported
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fwupd looking for os-release at /etc/os-release
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  creating path /boot/efi/EFI/nixos/fw
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0052 Fu  writing /boot/efi/EFI/nixos/fw/fwupd-42f29620-3d63-4f09-950b-9b7055570f28.cap with 9417280 bytes
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0070 Fu  FuHistory: modifying device 20F9CTO1WW System Firmware [444a229da2b21bc0d24faf814d1c58c5bff3315f], only version old 0.1.33
Aug 16 09:51:52 curie fwupd[1585]: 16:51:52:0079 Fu  Emitting PropertyChanged('Status'='idle')
```
