From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Mon, 25 Nov 2019 17:18:04 +0000
Message-ID: <74126.rc350316877@nixpkgs.nixlore.dev>
In-Reply-To: <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev> <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#discussion_r350316877
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -69,36 +69,36 @@ in {
> [...]
> -    print "$log\n";
> +    log = hass.succeed("cat ${configDir}/home-assistant.log")
> +    print("\n### home-assistant.log ###\n")
> +    print(log + "\n")
>  
>      # Check that no errors were logged
> -    $hass->fail("cat ${configDir}/home-assistant.log | grep -qF ERROR");
> +    hass.fail("cat ${configDir}/home-assistant.log | grep -qF ERROR")

couldn't this be a 

```python
assert "ERROR" not in log
```

?
