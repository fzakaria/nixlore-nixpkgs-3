From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Mon, 30 Dec 2019 22:58:17 +0000
Message-ID: <74126.rc362116533@nixpkgs.nixlore.dev>
In-Reply-To: <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev> <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#discussion_r362116533
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -69,36 +69,49 @@ in {
> [...]
> +    with subtest("Toggle a binary sensor using MQTT"):
> +        assert '"state": "off"' in hass.succeed(
> +            "curl http://localhost:8123/api/states/binary_sensor.mqtt_binary_sensor -H 'x-ha-access: ${apiPassword}'"
> +        )
> +        hass.wait_until_succeeds(
> +            "mosquitto_pub -V mqttv311 -t home-assistant/test -u homeassistant -P '${mqttPassword}' -m let_there_be_light"
> +        )
> +        assert '"state": "off"' in hass.succeed(

should be :
```suggestion
        assert '"state": "on"' in hass.succeed(
```
