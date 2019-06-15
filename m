From: "joakim1999" <joakim1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 64-bit wine prefix creation fails to copy 32-bit libraries due to wrapper
Date: Sat, 15 Jun 2019 18:34:33 +0000
Message-ID: <63170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63170
X-GitHub-Login: joakim1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Referencing issue #60260 point 5. I have encountered issues with wine due to this on several occasions. The most severe is that when you create a 64-bit wine prefix with the package wineWowPackages.full it will create a prefix with ONLY 64-bit dlls. The syswow64 folder is completely empty. This may cause alot of issues and needs to be dealt with.

If you want to see this yourself I have made a nix-shell command that reproduces and logs only 64-bit dlls being copied and the error where wine can't be loaded as an ELF executable:
`nix-shell -p wineWowPackages.full --run "WINEPREFIX=$HOME/.problematicwine WINEDEBUG=+wineboot,+setupapi wineboot 2>&1 | grep -e fakedlls -e ELF -A 5 -B 5"
`

_Originally posted by @joakim1999 in https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-502386680_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63170
