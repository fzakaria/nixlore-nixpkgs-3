From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.hbmqtt: 0.9.5 -> 0.9.6
Date: Sun, 02 Feb 2020 17:24:25 +0000
Message-ID: <79036.c581157271@nixpkgs.nixlore.dev>
In-Reply-To: <79036@nixpkgs.nixlore.dev>
References: <79036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79036#issuecomment-581157271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-assistant is broken on master with the same failure, and failure is not related to this bump:
```
hass: must succeed: hass-cli --server http://hass:8123 --password 'some_secret' --output json state get binary_sensor.mqtt_binary_sensor
hass # [   19.984161] hass[718]: 2020-02-02 17:15:52 WARNING (MainThread) [homeassistant.components.http.ban] Login attempt or request with invalid authentication from 127.0.0.1
hass # error: HomeAssistantCliError: Error while getting Entity binary_sensor.mqtt_binary_sensor: 401: Unauthorized
hass # Run with -x to see full exception information
hass: output:
error: command `hass-cli --server http://hass:8123 --password 'some_secret' --output json state get binary_sensor.mqtt_binary_sensor` failed (exit code 1)
```
