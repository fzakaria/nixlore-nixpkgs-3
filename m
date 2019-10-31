From: "iimog" <iimog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pyglet: Fix missing libraries
Date: Thu, 31 Oct 2019 07:45:03 +0000
Message-ID: <70967.c548251423@nixpkgs.nixlore.dev>
In-Reply-To: <70967@nixpkgs.nixlore.dev>
References: <70967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70967#issuecomment-548251423
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this commit fixes an issue with `pyglet` that prevented `gym` (see [demo](https://gym.openai.com/docs/)) from working. On current master I get this error message:
```
Traceback (most recent call last):
  File "simple.py", line 5, in <module>
    env.render()
  File "/nix/store/m09msp90g7xf1rxk8df6azl37lk34pmz-python3.7-gym-0.15.3/lib/python3.7/site-packages/gym/core.py", line 233, in render
    return self.env.render(mode, **kwargs)
  File "/nix/store/m09msp90g7xf1rxk8df6azl37lk34pmz-python3.7-gym-0.15.3/lib/python3.7/site-packages/gym/envs/classic_control/cartpole.py", line 150, in render
    from gym.envs.classic_control import rendering
  File "/nix/store/m09msp90g7xf1rxk8df6azl37lk34pmz-python3.7-gym-0.15.3/lib/python3.7/site-packages/gym/envs/classic_control/rendering.py", line 27, in <module>
    from pyglet.gl import *
  File "/nix/store/slipi43p97wjjf2ni43c3shs3phfrzb6-python3.7-pyglet-1.4.2/lib/python3.7/site-packages/pyglet/gl/__init__.py", line 237, in <module>
    import pyglet.window
  File "/nix/store/slipi43p97wjjf2ni43c3shs3phfrzb6-python3.7-pyglet-1.4.2/lib/python3.7/site-packages/pyglet/window/__init__.py", line 1883, in <module>
    from pyglet.window.xlib import XlibWindow as Window
  File "/nix/store/slipi43p97wjjf2ni43c3shs3phfrzb6-python3.7-pyglet-1.4.2/lib/python3.7/site-packages/pyglet/window/xlib/__init__.py", line 62, in <module>
    from pyglet.libs.x11 import xsync
  File "/nix/store/slipi43p97wjjf2ni43c3shs3phfrzb6-python3.7-pyglet-1.4.2/lib/python3.7/site-packages/pyglet/libs/x11/xsync.py", line 52, in <module>
    _lib = pyglet.lib.load_library('Xext')
  File "/nix/store/slipi43p97wjjf2ni43c3shs3phfrzb6-python3.7-pyglet-1.4.2/lib/python3.7/site-packages/pyglet/lib.py", line 19, in load_library
    raise Exception("Could not load library {}".format(names))
Exception: Could not load library ('Xext',)
```
It works without any issues when applying this fix. I also did not experience any other issues and the changes look good to me.
