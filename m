From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Mon, 30 Dec 2019 22:38:05 +0000
Message-ID: <74126.rc362113196@nixpkgs.nixlore.dev>
In-Reply-To: <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev> <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#discussion_r362113196
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -69,36 +69,49 @@ in {
> [...]
> -    $hass->succeed("${hassCli} state edit binary_sensor.mqtt_binary_sensor --json='{\"state\": \"off\"}'");
> -    $hass->succeed("curl http://localhost:8123/api/states/binary_sensor.mqtt_binary_sensor -H 'x-ha-access: ${apiPassword}' | grep -qF '\"state\": \"off\"'");
> +    with subtest("Toggle a binary sensor using hass-cli"):
> +        assert '"state": "on"' in hass.succeed(
> +            "${hassCli} --output json state get binary_sensor.mqtt_binary_sensor"
> +        )
> +        hass.succeed(
> +            "${hassCli} state edit binary_sensor.mqtt_binary_sensor --json=\'{"state": "off"}\'"

 you've got some typo there:
```suggestion
            "${hassCli} state edit binary_sensor.mqtt_binary_sensor --json='{\"state\": \"off\"}'" 
```
