From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OSError: [Errno 30] Read-only file system: '/boot/efi/nixos/vgbwi0dnqv79j3k051myc6vbyqkjwns6-linux-4.9.37-bzImage.efi'
Date: Fri, 01 Sep 2017 10:48:33 +0000
Message-ID: <28817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28817
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After messing around with the wrapper scripts I use for rebuilding my system, suddenly most of my generations no longer boot, and rebuilds (this time the normal kind without a script) no longer work (for a configuration that built in the past). They yield the following error:

    meso% sudo nixos-rebuild switch
    building Nix...
    building the system configuration...
    Traceback (most recent call last):
      File "/nix/store/3qbr1aa4psdiwhsfmmsk6pab82l0a6d5-systemd-boot-builder.py", line 149, in <module>
    main()
      File "/nix/store/3qbr1aa4psdiwhsfmmsk6pab82l0a6d5-systemd-boot-builder.py", line 142, in main
    remove_old_entries(gens)
      File "/nix/store/3qbr1aa4psdiwhsfmmsk6pab82l0a6d5-systemd-boot-builder.py", line 105, in remove_old_entries
        os.unlink(path)
    OSError: [Errno 30] Read-only file system: '/boot/efi/nixos/vgbwi0dnqv79j3k051myc6vbyqkjwns6-linux-4.9.37-bzImage.efi'
    warning: error(s) occurred while switching to the new configuration

The last line - `OSError: [Errno 30] Read-only file system: '/boot/efi/nixos/vgbwi0dnqv79j3k051myc6vbyqkjwns6-linux-4.9.37-bzImage.efi'` is the error I get when trying to boot most of my generations.

This leads me to believe I have done something *monumentally* stupid with my scripts. For completeness, they look something like this (`update-rebuild` is the one I ran just before the trouble)

`update-rebuild`:  `sudo -i nix-channel --update && rebuild-system && clean-system && exit`

`rebuild-system`:  `sudo cp -R /my/config/directory/* /etc/nixos && sudo nixos-rebuild switch`

`clean-system`:    `nix-collect-garbage --delete-older-than 31d`

I used to have the scripts have no `sudo`s in them, but I wanted to install them declaratively and tried this approach.

* System: NixOS 17.03.1517.849b5a5193 (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: "17.03.1775.56da88a298"
* Sandboxing enabled: nope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28817
