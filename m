From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsaLib bump to 1.1.9 broke pulseaudio (no outputs found)
Date: Tue, 11 Jun 2019 21:48:44 +0000
Message-ID: <62999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62999
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After the recent alsaLib bump from 1.1.8 to 1.1.9 pulseaudio has stopped finding audio outputs on my system. `journalctl -b` contains the following relevant errors:

```
Jun 11 23:32:54 lowell.delroth.net xsession[1723]: E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc-pulseaudio-12.2/lib/pulse-12.2/modules/module-alsa-card.so: /nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc$
Jun 11 23:32:54 lowell.delroth.net xsession[1723]: E: [pulseaudio] modinfo.c: Failed to open module "/nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc-pulseaudio-12.2/lib/pulse-12.2/modules/module-alsa-card": file not found
Jun 11 23:32:54 lowell.delroth.net xsession[1723]: E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc-pulseaudio-12.2/lib/pulse-12.2/modules/module-alsa-sink.so: /nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc$
Jun 11 23:32:54 lowell.delroth.net xsession[1723]: E: [pulseaudio] modinfo.c: Failed to open module "/nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc-pulseaudio-12.2/lib/pulse-12.2/modules/module-alsa-sink": file not found
Jun 11 23:32:54 lowell.delroth.net xsession[1723]: E: [pulseaudio] ltdl-bind-now.c: Failed to open module /nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc-pulseaudio-12.2/lib/pulse-12.2/modules/module-alsa-source.so: /nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9$
Jun 11 23:32:54 lowell.delroth.net xsession[1723]: E: [pulseaudio] modinfo.c: Failed to open module "/nix/store/hfvl7fdbdg0fhwxnkd8y32lw5kicw9yc-pulseaudio-12.2/lib/pulse-12.2/modules/module-alsa-source": file not found
```

https://bugzilla.opensuse.org/show_bug.cgi?id=1132880 seems related.

### Steps to reproduce

For me, nothing but upgrading to latest nixpkgs master. But I'm surprised nobody else has reported this issue so far, there might be something specific to my system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62999
