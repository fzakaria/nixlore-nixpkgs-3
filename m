From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Thu, 21 Feb 2019 20:36:03 +0000
Message-ID: <55958.c466156497@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466156497
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thank you for your explanations, I understand where the error comes from now !

I did some digging around to know why the `sensor.mqtt` line has disappeared from the `component-packages.nix` with the update. This is what I found out:
- on the home-assistant repository, the code for the mqtt sensor was moved from the `homeassistant/components/sensor/mqtt.py` to `homeassistant/components/mqtt/sensor.py` between `0.85.1` and `0.86.4`
- this means that the `sensor.mqtt` is now `mqtt.sensor` in the `component-packages.nix`

When I define a mqtt sensor in my nixos config, will the nixos module be able to do the conversion from `sensor.mqtt` to `mqtt.sensor` (I don't fully understand the code in the nixos module, especially the `useComponentPlatform` code) ?
