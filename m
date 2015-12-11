From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-music: add missing requests2 dependency
Date: Fri, 11 Dec 2015 08:06:50 +0000
Message-ID: <11627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11627
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
```
$ gnome-music 
Traceback (most recent call last):
  File "/nix/store/yvnk7vckbzdfdxhm70dcgfd8vdp2ck8n-gnome-music-3.18.0/bin/.gnome-music-wrapped", line 82, in <module>
    from gnomemusic.application import Application
  File "/nix/store/yvnk7vckbzdfdxhm70dcgfd8vdp2ck8n-gnome-music-3.18.0/lib/python3.4/site-packages/gnomemusic/application.py", line 37, in <module>
    from gnomemusic.window import Window
  File "/nix/store/yvnk7vckbzdfdxhm70dcgfd8vdp2ck8n-gnome-music-3.18.0/lib/python3.4/site-packages/gnomemusic/window.py", line 39, in <module>
    from gnomemusic.player import Player, SelectionToolbar
  File "/nix/store/yvnk7vckbzdfdxhm70dcgfd8vdp2ck8n-gnome-music-3.18.0/lib/python3.4/site-packages/gnomemusic/player.py", line 50, in <module>
    import requests
ImportError: No module named 'requests'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11627
base-commit: 0a5d840b64a234c68d4fa3de8e54d62ec65d5e9d
