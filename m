From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla window is black when loaded as a plugin
Date: Mon, 02 Sep 2019 10:32:13 +0000
Message-ID: <67923.c527097051@nixpkgs.nixlore.dev>
In-Reply-To: <67923@nixpkgs.nixlore.dev>
References: <67923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67923#issuecomment-527097051
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to reproduce:

- Load carla in a plugin host
- Try to open vst ui

Plugin hosts I tried: Helio Workstation, REAPER. To allow plugin hosts to find the plugin, symlink `~/.vst` to `~/.nix-profile/lib/vst` and install `carla` into the environment.
```
Traceback (most recent call last):
  File "/home/suhr/.vst/carla.vst/resources/carla-plugin-patchbay", line 22, in <module>
    from PyQt5.QtGui import QKeySequence, QMouseEvent
ModuleNotFoundError: No module named 'PyQt5'
waitForClientFirstMessage() - read returned 0
```
My custom [carla package](https://github.com/suhr/nur-packages/blob/f982add90f1f3694d3d3f0d27283bce9c138e3db/pkgs/carla/default.nix) didn't have the problem with PyQt5 (though it had all other kinds of issues). But it also had the black window problem, so don't close this issue straight after fixing the problem with PyQt5.
