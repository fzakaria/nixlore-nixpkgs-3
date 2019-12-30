From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Mon, 30 Dec 2019 23:00:27 +0000
Message-ID: <74126.rc362116841@nixpkgs.nixlore.dev>
In-Reply-To: <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev> <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#discussion_r362116841
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -69,36 +69,49 @@ in {
> [...]
> +        log = hass.succeed("cat ${configDir}/home-assistant.log")
> +        print("\n### home-assistant.log ###\n")
> +        print(log + "\n")
>  
> -    # Check that no errors were logged
> -    $hass->fail("cat ${configDir}/home-assistant.log | grep -qF ERROR");
> +    with subtest("Check that no errors were logged"):
> +        assert "ERROR" not in log

this will work:
```python
    with subtest("Print log to ease debugging"):
        print("\n### home-assistant.log ###\n")
        print(hass.succeed("cat ${configDir}/home-assistant.log"))

    with subtest("Check that no errors were logged"):
        assert "ERROR" not in hass.succeed("cat ${configDir}/home-assistant.log")
```
