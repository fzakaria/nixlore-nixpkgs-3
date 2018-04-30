From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 30 Apr 2018 16:20:44 +0000
Message-ID: <39386.c385450295@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-385450295
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The script does not really expect any foreign files. All files under /boot/efi/nixos in each of packages listed in the applications option would need to be added to the known_paths whitelist; the clean-up, then, would need to call shutil.rmtree for directories. File conflicts between different application packages should be also handled.


In that case can you set `/boot/efi/nixos/fw` (and all contents) to be created and owned specifically by these packages? 

> We do not really do anything during install time, other that adding files to the Nix store. If we somehow want to modify the system, it needs to be done during system generation building.

So both creating `/boot/efi/nixos/fw` and copying the EFI application will have to happen at that time (or someone will need to work out a patch for the upstream issue to have fwupdate manage creation of that directory and bootloader)
