From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Sun, 08 Apr 2018 10:27:16 +0000
Message-ID: <38577.c379539205@nixpkgs.nixlore.dev>
In-Reply-To: <38577@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#issuecomment-379539205
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
I've copied the files of that commit to my own `nixpkgs` and tried to change the config to:
```
  # Enable Home Assistant, open port and add the hass user to the dialout group
  services.home-assistant.enable = true;
  services.home-assistant.package = pkgs.home-assistant.override {
    extraComponents = [ "zwave" ];
  };

  networking.firewall.allowedTCPPorts = [ 8123 ];
  users.extraUsers.hass.extraGroups = [ "dialout" ];
```

That resulted in a python error log from home-assistant that complaints about a missing python module named `openzwave`. So I'm not sure I trust `extraComponents` at all :p
