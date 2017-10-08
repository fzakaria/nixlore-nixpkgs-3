From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install and absolute paths in configuration.nix
Date: Sun, 08 Oct 2017 08:48:24 +0000
Message-ID: <30213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30213
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm not sure if this is really considered an issue, or if it's a new one, but I think it's very painful that nixos-install from the 17.09 installer (and perhaps before that, too?) will not simply *work* if I muck up my system and try to rescue it by mounting my root tree and running nixos-install from the iso. If, for instance, hardware-configuration.nix is imported with an absolute path relative to the new root (that is, /mnt in the installer) it fail importing. Would it be possible for all of this to occur in a chroot or a similar method, so that any mix of relative and absolute paths in configuration.nix will not bother the installer?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30213
