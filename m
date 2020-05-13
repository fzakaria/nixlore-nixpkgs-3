From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 16:27:24 +0000
Message-ID: <87730.c628101998@nixpkgs.nixlore.dev>
In-Reply-To: <87730@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#issuecomment-628101998
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think overriding X11/fontconfig default DPI is a good idea. Lots of things act awkwardly or break with dpi ≠ 96 and, e.g. sway and GNOME kind of expect X11/fontconfig settings to be unscaled for Wayland HiDPI. Similarly, hardcoding `GDK_SCALE`/`_JAVA_OPTIONS` is inappropriate as many people will want fractional or 3× scaling and in general you shouldn't set `GDK_SCALE` if you don't have to (it breaks per-monitor scaling factors among other things).

The console font `latarcyrheb-sun32` is larger than `ter-u28n` (in fact it's the largest size the Linux console will support), and is already included in `kbd` (so avoids the `terminus_font` dependency). It's upscaled, though; I forget if Terminus ships with 16x32 fonts but `spleen` does.

Is there a reason to set `boot.loader.systemd-boot.consoleMode`? UEFI firmware will generally initialize at the native resolution of the panel, and the default is to `keep` it. It seems [ArchWiki's recommendation](https://wiki.archlinux.org/index.php?title=HiDPI&oldid=612257#systemd-boot) is to set it to `1`, which `loader.conf(5)` documents as meaning an 80x50 mode that is "not supported by all devices", but I don't think that's a good way to increase the font size: changing graphics mode during boot is slow and leads to flickering and bad LCD panel scaling, which is exactly the kind of thing fussy modern HiDPI laptop users don't like :) That said, I haven't tested it: if it just results in the UEFI firmware emulating a lower "text display resolution" on top of the native panel resolution then it could be a good solution.

(Basically the common theme here is that there's not a lot you can usefully statically set to get HiDPI configs working. But I think having a profile to get console/bootloader fonts readable is a good idea, especially if `nixos-generate-config` could autodetect HiDPI, and it gives the opportunity to add toolkit/desktop-environment-specific workarounds in the module where needed.)
