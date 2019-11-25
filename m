From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Mon, 25 Nov 2019 17:15:18 +0000
Message-ID: <74126.rc350315543@nixpkgs.nixlore.dev>
In-Reply-To: <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev> <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#discussion_r350315543
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -69,36 +69,36 @@ in {
> [...]
> -    $hass->succeed("test -L ${configDir}/configuration.yaml");
> +    hass.succeed("test -L ${configDir}/configuration.yaml")
>      # The lovelace config is copied because lovelaceConfigWritable = true
> -    $hass->succeed("test -f ${configDir}/ui-lovelace.yaml");
> +    hass.succeed("test -f ${configDir}/ui-lovelace.yaml")
>  
>      # Check that Home Assistant's web interface and API can be reached
> -    $hass->waitForOpenPort(8123);

all comments could be the titles of a `subtest`, then this information would even be visible in the log later for more clarity.
