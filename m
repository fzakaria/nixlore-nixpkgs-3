From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 28.7.0 -> 28.7.1
Date: Sat, 21 Sep 2019 19:20:27 +0000
Message-ID: <69206.c533823765@nixpkgs.nixlore.dev>
In-Reply-To: <69206@nixpkgs.nixlore.dev>
References: <69206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69206#issuecomment-533823765
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it checks for the existence of a dbus session bus to provide a notification.
> On a build on hydra this won't happen, so likely the reason why it doesn't try to bring in that additional buildtime dependency.

You mean the dbus dependencies? I'll check if that's the only thing they're required for and remove them if that's the case.
It actually seems to be tripping before the actual contact with dbus, while trying to import a Python dbus library, but ofc there's no point in having any of that enabled on Hydra.
```python
                try:
                    import dbus
                except ImportError:
                    raise Exception('Install the python dbus module to '
                        'get a notification when the build finishes.')
```

> My advice would be to completely remove that code with a patch. It's not friendly for a nix build.

I know bugger-all about Python or the mach build system, so I don't feel comfortable meddling with that and patching out stuff, but I think i found a flag to disable *just* the notification stuff. I'll submit it once I've tested locally that it works properly.
