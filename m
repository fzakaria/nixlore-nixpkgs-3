From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setting fonts.fontconfig.dpi gives coerse error
Date: Sun, 01 Feb 2015 22:12:50 +0000
Message-ID: <6091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6091
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to set DPI for my monitor
``` nix
{
  fonts.fontconfig = {
    dpi = "102";
    hinting.autohint = false;
    ultimate.rendering = pkgs.fontconfig-ultimate.rendering.ubuntu;
  };
}
```
This gives me following error:

> cannot coerce an integer to a string, at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/config/fonts/fontconfig.nix":204:52
``` nix
# fontconfig.nix source cut
${optionalString (fontconfig.dpi != 0) ''
  <match target="pattern">
    <edit name="dpi" mode="assign">
      <double>${fontconfig.dpi}</double>
    </edit>
  </match>
''}
```
If I change `dpi` to sting, this unsurprisingly gives another error:

> The option value `fonts.fontconfig.dpi' in`/etc/nixos/fonts-configuration.nix' is not a integer.

pinging @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6091
