From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Fri, 26 Apr 2019 00:05:55 +0000
Message-ID: <60217.c486879943@nixpkgs.nixlore.dev>
In-Reply-To: <60217@nixpkgs.nixlore.dev>
References: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217#issuecomment-486879943
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A number of platforms failed to initialize for me:

 - darksky
 - pushover
 - broadlink
 - onkyo

```
Error setting up platform pushover

Traceback (most recent call last):
  File "/nix/store/1zvaffg7c9n2nwyqsfnsram172h8jqal-homeassistant-0.92.0/lib/python3.7/site-packages/homeassistant/components/notify/__init__.py", line 71, in async_setup_platform
    platform.get_service, hass, p_config, discovery_info)
  File "/nix/store/kimimvhimclyfzlncpg36zjni3wn70nq-python3-3.7.3/lib/python3.7/concurrent/futures/thread.py", line 57, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/1zvaffg7c9n2nwyqsfnsram172h8jqal-homeassistant-0.92.0/lib/python3.7/site-packages/homeassistant/components/pushover/notify.py", line 26, in get_service
    from pushover import InitError
ModuleNotFoundError: No module named 'pushover'
```
