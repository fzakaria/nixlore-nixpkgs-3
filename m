From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-telegram: 0.4.0.post1 -> 0.5.0
Date: Wed, 20 Mar 2019 11:11:31 +0000
Message-ID: <56193.c474786082@nixpkgs.nixlore.dev>
In-Reply-To: <56193@nixpkgs.nixlore.dev>
References: <56193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56193#issuecomment-474786082
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw we should definetely backport this as `mautrix-telegram` 0.4.0.post1 fails when running `mautrix-telegram -g` with the following error:
```
→ ./result/bin/mautrix-telegram -g -c ../mautrix-telegram/config.yaml
Traceback (most recent call last):
  File "/nix/store/k0lgh8g637r35bb6ywl90b7xfyhdak4l-python3.7-mautrix-telegram-0.4.0.post1/bin/.mautrix-telegram-wrapped", line 7, in <module>
    from mautrix_telegram.__main__ import main
  File "/nix/store/k0lgh8g637r35bb6ywl90b7xfyhdak4l-python3.7-mautrix-telegram-0.4.0.post1/lib/python3.7/site-packages/mautrix_telegram/__main__.py", line 31, in <module>
    from .web.provisioning import ProvisioningAPI
  File "/nix/store/k0lgh8g637r35bb6ywl90b7xfyhdak4l-python3.7-mautrix-telegram-0.4.0.post1/lib/python3.7/site-packages/mautrix_telegram/web/__init__.py", line 1, in <module>
    from .provisioning import ProvisioningAPI
  File "/nix/store/k0lgh8g637r35bb6ywl90b7xfyhdak4l-python3.7-mautrix-telegram-0.4.0.post1/lib/python3.7/site-packages/mautrix_telegram/web/provisioning/__init__.py", line 28, in <module>
    from ...user import User
  File "/nix/store/k0lgh8g637r35bb6ywl90b7xfyhdak4l-python3.7-mautrix-telegram-0.4.0.post1/lib/python3.7/site-packages/mautrix_telegram/user.py", line 33, in <module>
    from .abstract_user import AbstractUser
  File "/nix/store/k0lgh8g637r35bb6ywl90b7xfyhdak4l-python3.7-mautrix-telegram-0.4.0.post1/lib/python3.7/site-packages/mautrix_telegram/abstract_user.py", line 25, in <module>
    from telethon.tl.types import (
ImportError: cannot import name 'UpdateChatAdmins' from 'telethon.tl.types' (/nix/store/06amhafx1ahwdcgw6kjkq0qjggim5dyp-python3.7-telethon-1.5.5/lib/python3.7/site-packages/telethon/tl/types/__init__.py)
```
