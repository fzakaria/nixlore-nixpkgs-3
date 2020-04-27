From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Mon, 27 Apr 2020 11:46:08 +0000
Message-ID: <85074.c619931049@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-619931049
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I boot up, I'm prompted for the passphrase to decrypt the root drive before arriving at the boot menu (where generations are listed). This is why I'm not sure I'd be able to rollback if it went wrong.

Hm, than support for decryption should be in the used bootloader, which from your description should be grub. Since this initial decryption to access the boot partition does not use the kernel at all, the grub decryption shouldn't break even if we remove the kernel module. Please confirm this from your configuration, it should contain something like:
```
    boot.loader.grub = {
      enable = true;
      version = 2;
      device = "nodev";
      efiSupport = true;
      enableCryptodisk = true;
    };
```
(copied from the NixOS wiki [here](https://nixos.wiki/wiki/Full_Disk_Encryption)). This would mean that it should also be safe to test this PR on your system. Of course I understand if you are still reluctant to test the change on your production system, no pressure :smiley:. It would be helpful to have a minimal reproducible configuration, than I could test this against a local VM.
