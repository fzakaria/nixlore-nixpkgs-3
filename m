From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .xoj mime-type does not get installed, when installing xournal via nix-env.
Date: Mon, 06 Nov 2017 18:42:04 +0000
Message-ID: <31328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31328
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The mime-type file included in the xournal package in merge request #20558 does not get linked into the user-environment when installed with nix-env. This works, when installed via system environment. I cannot tell, if this is a problem with nix or this specific package. Or is this even intended? I don’t know enough about mime-types in nixos to fix this on my own.

### Steps to reproduce

1. Add `xournal` to `environment.systemPackages` and rebuild.
2. Run `nix-env -iA nixos.xournal`.
3. Compare the output off `find /nix/store -name 'xournal.xml'` (Do `nix-collect-garbage` first, if the output is very long. There probably is a better way to do this, please enlighten me.):

I find a line

    /nix/store/…-system-path/share/mime/packages/xournal.xml

but no line 

    /nix/store/…-user-environment/share/mime/packages/xournal.xml

## Technical details

* System: `Nixos 17.09.1997.1a8a95e879 (Hummingbird)`
* Nix version: `1.11.15`
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31328
