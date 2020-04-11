From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS initrd secrets fallback support shouldn't run as part of a build
Date: Sat, 11 Apr 2020 15:07:09 +0000
Message-ID: <85000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85000
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script that packs secrets into initrd is run as part of `nixos-rebuild` when the bootloader supporst initrd secrets, but as part of the system build when it doesn't. This means that sandboxing affects the ability to set options like `boot.initrd.ssh.hostKeys = [ "/root/..." ];` that aren't accessible from within the sandbox.

The handling should probably be split up so that it runs separately to the Nix build process regardless of bootloader support, since ideally the Nix builders won't have access to serets.

I believe this is part of the cause for #84976.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85000
