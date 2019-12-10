From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.home-assistant: port to python
Date: Tue, 10 Dec 2019 10:36:04 +0000
Message-ID: <74126.rc355960731@nixpkgs.nixlore.dev>
In-Reply-To: <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
References: <74126@nixpkgs.nixlore.dev> <74126.patch.631cbc3c418a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74126#discussion_r355960731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -69,36 +69,35 @@ in {
> [...]
>  
> -    # Print log to ease debugging
> -    my $log = $hass->succeed("cat ${configDir}/home-assistant.log");
> -    print "\n### home-assistant.log ###\n";
> -    print "$log\n";
> +    with subtest("Print log to ease debugging"):
> +        log = hass.succeed("cat ${configDir}/home-assistant.log")
> +        print("\n### home-assistant.log ###\n")"):

This is a syntax error:

```suggestion
        print("\n### home-assistant.log ###\n")")
```
