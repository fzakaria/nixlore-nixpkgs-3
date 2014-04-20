From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uzbl doesn't work out of the box
Date: Sun, 20 Apr 2014 14:55:42 +0000
Message-ID: <2332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2332
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After `nix-env -i uzbl`:
```
✓ lenalee shana % uzbl-tabbed &                                                                              % [P /tmp ] [J 2 ] [L 25 ] 
[3] 4228
✓ lenalee shana % Traceback (most recent call last):                                                         % [P /tmp ] [J 3 ] [L 26 ] 
  File "/home/shana/.nix-profile/bin/uzbl-tabbed", line 140, in <module>
    import pygtk
ImportError: No module named pygtk

[3]  + exit 1     uzbl-tabbed
✓ lenalee shana % uzbl-browser                                                                               % [P /tmp ] [J 2 ] [L 26 ] 

(.uzbl-core-wrapped:4229): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
zsh: trace trap  uzbl-browser
✗ 133 lenalee shana % uzbl-core                                                                              % [P /tmp ] [J 2 ] [L 27 ] 

(.uzbl-core-wrapped:4236): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
zsh: trace trap  uzbl-core
```
Seems like missing deps for the first bit and some missing config for the other two.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2332
