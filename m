From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebuilt and switched to NixOS 17.03 and rebooting results in "Unsupported bzimage"
Date: Sun, 19 Mar 2017 13:25:35 +0000
Message-ID: <24055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24055
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was upgrading from a 16.03 to 17.03 (from nixpkgs channels).

After running nixos-rebuild switch it resulted in some errors, but sudo broke so I had to restart.

Upon restarting, the systemd boot tells me about 2 NixOS generations, trying to launch either one results in: `Error loading \efi\nixos\6126kaj2jq...-linux-4.1.38-bzImage.efi: Unsupported`.

Then I booted into my second boot partition, successfully ran `nixos-rebuild switch --install-bootloaders`, still resulted in the same error.

Something's wrong with the systemd-boot and/or the bzimage efi on 17.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24055
