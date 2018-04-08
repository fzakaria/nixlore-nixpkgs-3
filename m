From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 09:22:41 +0000
Message-ID: <38577.c379535080@nixpkgs.nixlore.dev>
In-Reply-To: <38577@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#issuecomment-379535080
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  services.home-assistant.package = pkgs.home-assistant.override {
    extraPackages = ps: [ python_openzwave ];
    extraComponents = [ "zwave" ];
  };
```

results in: `error: undefined variable 'python_openzwave' at /etc/nixos/configuration.nix:44:27`


and if I remove my patch from home-assistant/default.nix and use this configuration:
```nix
  # Enable Home Assistant, open port and add the hass user to the dialout group
  services.home-assistant.enable = true;
  services.home-assistant.package = pkgs.home-assistant.override {
    extraPackages = ps: [ pkgs.python36Packages.python_openzwave ];
    extraComponents = [ "zwave" ];
  };

  networking.firewall.allowedTCPPorts = [ 8123 ];
  users.extraUsers.hass.extraGroups = [ "dialout" ];
```

It just doesn't work inside of home-assistant, and I can find the following error in the debug log:
```
Error during setup of component zwave

Traceback (most recent call last):
  File "/nix/store/vv7ay3lp7l19japagig92s93f8cjlggg-homeassistant-0.65.5/lib/python3.6/site-packages/homeassistant/setup.py", line 145, in _async_setup_component
    component.setup, hass, processed_config)
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/asyncio/futures.py", line 327, in __iter__
    yield self  # This tells Task to wait for completion.
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/asyncio/tasks.py", line 250, in _wakeup
    future.result()
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/asyncio/futures.py", line 243, in result
    raise self._exception
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/concurrent/futures/thread.py", line 56, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/vv7ay3lp7l19japagig92s93f8cjlggg-homeassistant-0.65.5/lib/python3.6/site-packages/homeassistant/components/zwave/__init__.py", line 250, in setup
    from pydispatch import dispatcher
ModuleNotFoundError: No module named 'pydispatch'
```
