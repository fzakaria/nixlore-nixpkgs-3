From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: Font setting controls graphical mode
Date: Thu, 23 Apr 2020 00:32:00 +0000
Message-ID: <85828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85828
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably due to a historical accident, the option

```
boot.loader.grub.font

  type:    null or path
  default: "${pkgs.grub2}/share/grub/unicode.pf2"
```

is what controls whether the GRUB2 goes into full-graphical mode or whether it uses console mode  output (which still renders a GRUB selection menu, but completely destroys the use of remote virtual consoles like HP's iLO `textcons` that cannot render pixel-based outputs).

This is also undocumented.

The code that does it is: https://github.com/NixOS/nixpkgs/blob/c52cc1953c8c8bf55b52820cb808b060c3d3dcf3/nixos/modules/system/boot/loader/grub/install-grub.pl#L290-L303


Key thing here: `if ($font)` controls `terminal_output gfxterm`.

I think it is bad because it is suboptimal for servers, and the selection of whether you want GRUB2 to be console or pixel-based should be a proper, explicit setting, like `boot.loader.grub.gfxterm`.

(In the spirit of how don't enable nginx by just setting one of its detail options.)

We might then want to enable `boot.loader.grub.gfxterm` by default for backwards compatibility, and write in the font options (and the various other `gfx*` options) that they are only relevant if it is true.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85828
