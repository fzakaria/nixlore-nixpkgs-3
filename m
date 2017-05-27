From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sat, 27 May 2017 00:33:43 +0000
Message-ID: <24986.c304414057@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-304414057
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I finally made some progress. Adding the packages gobjectIntrospection gsettings_desktop_schemas, and wrapGAppsHook it seems to boot but now I'm getting a different error:
```
** (.onboard-wrapped:6052): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
17:05:26.646 WARNING Onboard.Keyboard: Atspi typelib missing, at-spi key-synth unavailable
17:05:26.656 WARNING Onboard.AtspiStateTracker: Atspi typelib missing, auto-show unavailable
17:05:26.682 WARNING Config: mousetweaks GSettings schema not found, mousetweaks integration disabled.
Traceback (most recent call last):
  File "/nix/store/l8bry5j9nf10kk0vgchx9ghmpblr4qhx-onboard-1.4.1/bin/..onboard-wrapped-wrapped", line 37, in <module>
    ob = Onboard()
  File "/nix/store/l8bry5j9nf10kk0vgchx9ghmpblr4qhx-onboard-1.4.1/lib/python3.5/site-packages/Onboard/OnboardGtk.py", line 148, in __init__
    self.init()
  File "/nix/store/l8bry5j9nf10kk0vgchx9ghmpblr4qhx-onboard-1.4.1/lib/python3.5/site-packages/Onboard/OnboardGtk.py", line 178, in init
    config.init()
  File "/nix/store/l8bry5j9nf10kk0vgchx9ghmpblr4qhx-onboard-1.4.1/lib/python3.5/site-packages/Onboard/Config.py", line 370, in init
    self.install_dir = self._get_install_dir()
  File "/nix/store/l8bry5j9nf10kk0vgchx9ghmpblr4qhx-onboard-1.4.1/lib/python3.5/site-packages/Onboard/Config.py", line 1449, in _get_install_dir
    assert(result) # warn early when the installation dir wasn't found
AssertionError
```
