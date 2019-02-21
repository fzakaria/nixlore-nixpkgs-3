From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Thu, 21 Feb 2019 07:31:46 +0000
Message-ID: <55958.c465892382@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-465892382
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any other mention of `sensor.mqtt` in my config, although I have also configured an external mqtt brocker with
```nix
services.home-assistant.config.mqtt = {
            broker = "127.0.0.1";
            username = "homeassistant";
            # password = "";
          };
```
which might change the evaluation.

I can confirm that when I remove the sensor config, the evaluation error goes away, which is why I didn't think I needed to include the brocker config.

Those are the only mention of `mqtt` in my config I promise!

Still it's strange that the line was removed from `component-packages.nix` no ?
