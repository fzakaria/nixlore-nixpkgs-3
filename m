From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature request: a way to put a build in a GRUB submenu without making it the default
Date: Mon, 14 Aug 2017 15:18:52 +0000
Message-ID: <28262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28262
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When you ``nixos-rebuild switch`` (and presumably also when you ``boot``) with a ``-p`` flag, to put the build in a GRUB submenu, it also gets added to the GRUB main menu, so IOW it becomes the default boot.
It would be nice if there was a way to put the build just in the submenu.  
Arguably, the ``-p`` flag should always but the build just in the submenu, and never make it the default.

My use case is as follows:
I have 2 configs for my laptop: one for maximum battery life, and one for real-time audio, with a separate kernel.
I have the battery config as my default, and I build the audio one with: ``nixos-rebuild switch -p rt -I nixos-config=/my-rt-conf``.

How do other [musnix](https://github.com/musnix/musnix) users handle this?
@henrytill @tg-x @thomas-morgan @pngwjpgh @kmicu @cillianderoiste @cleverca22 @michalrus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28262
