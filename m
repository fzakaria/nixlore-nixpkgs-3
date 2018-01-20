From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sat, 20 Jan 2018 20:21:18 +0000
Message-ID: <33675.c359199402@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-359199402
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started `hass` another time (without an existing configuration) and took note of all components that are loaded:
```
history
recorder
http
frontend
api
websocket_api
system_log
introduction
persistent_notification
updater
group
tts
tts.google
config
logbook
conversation
sun
sensor
sensor.yr
cloud
automation
script
discovery
map
config.script
config.core
config.hassbian
config.customize
config.group
config.automation
```
These should correspond to the default config: https://github.com/home-assistant/home-assistant/blob/master/homeassistant/config.py#L64
I think we should include all of their dependencies as listet in https://github.com/home-assistant/home-assistant/blob/master/requirements_all.txt by default.
