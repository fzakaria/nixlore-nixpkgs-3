From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Thu, 21 Feb 2019 07:38:22 +0000
Message-ID: <55958.c465893883@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-465893883
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed now that I have forgotten `autoExtraComponents = true;` in my config...

Here is the actual pieces of relevant config:
```nix
services.home-assistant = {
  enable = true;
  autoExtraComponents = true;
  package = unstable.home-assistant;
  config = {
    mqtt = {
      broker = "127.0.0.1";
      username = "homeassistant";
      # password = "";
    };
    sensor = [ 
      {
        name = "Temperature room";
        platform = "mqtt";
        state_topic = "sensors/temperature/room";
        qos = 0;
        unit_of_measurement = "°C";
      }
    ];
  };
};
```
