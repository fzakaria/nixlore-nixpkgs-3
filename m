From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation on XFCE panel plugins
Date: Fri, 01 May 2026 01:31:43 +0000
Message-ID: <18724.c4357291476@nixpkgs.nixlore.dev>
In-Reply-To: <18724@nixpkgs.nixlore.dev>
References: <18724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18724#issuecomment-4357291476
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is effectively resolved by the current state of the XFCE module — panel plugins work via the standard `environment.systemPackages` flow, with no special incantation needed:

- `nixos/modules/services/x11/desktop-managers/xfce.nix` sets `environment.pathsToLink = [ "/share/xfce4" "/lib/xfce4" ... ]`, so any system package providing files under those subpaths gets symlinked into `/run/current-system/sw/...` where `xfce4-panel` looks for plugins.
- Commonly used plugins (e.g. `xfce4-pulseaudio-plugin`) are already included by the module.
- The `xfce4panel_gtk3` override hack mentioned in the 2016 discussion is obsolete — there is no longer a gtk2/gtk3 split.

The literal docs gap (a dedicated "Panel plugins" section in `nixos/doc/manual/configuration/xfce.chapter.md`, alongside the existing Thunar plugins section) still exists, but as lukateras noted in 2017, the practical answer is "just install the plugin and that's it." Closing — happy to take a docs PR if anyone wants to add that paragraph.
