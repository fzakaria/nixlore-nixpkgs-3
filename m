From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseaudio and sound.extraConfig step on each other
Date: Mon, 15 May 2017 00:58:48 +0000
Message-ID: <25790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25790
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `hardware.pulseaudio.enable` to `true` while setting `sound.extraConfig` to any non-empty value will cause a build failure because alsa.nix and pulseaudio.nix both attempt to create /etc/asound.conf. The correct result would be for the contents of `sound.extraConfig` to be written out at the end of /etc/asound.conf, after the stanzas provided by pulseaudio.

Somewhat relatedly, the `!` in `pcm.!default` and `ctl.!default` in pulseaudio's generated config doesn't make a whole lot of sense. `!` means "override", currently there is nothing for it to override, and we would like user config to override generated config, not the other way around. However, as long as user config is placed in the file *after* generated config then I don't think the `!` actually makes any difference.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25790
