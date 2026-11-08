From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 16:34:06 +0000
Message-ID: <543034.rc4506938572@nixpkgs.nixlore.dev>
In-Reply-To: <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4506938572
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108163406.36h1er1471egfN9vKDfzPAfZPy6tmAJJ9U2zhnbHJEM@z>

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,141 @@
> [...]
> +      --property=RestrictAddressFamilies=AF_INET6 \
> +      --property=Conflicts=isponsorblocktv.service \
> +      -- \
> +      ${isponsorblocktv-pkg} --setup --data /var/lib/isponsorblocktv
> +  '';
> +in
> +{
> +  options.services.isponsorblocktv = {

I wonder if we should have a way to declare the configuration file as part of the nix configuration. This would feel the more idiomatic way to define a module, compared to running `isponsorblocktv-setup` and editing the config in the state directory.

If we do that we might also be able to run the service as `DynamicUser`. I assume it isn't keeping any state apart the configuration.

The generated config file looks like this for my setup:
```
{
    "devices": [
        {
            "screen_id": "REDACTED",
            "name": "YouTube on TV",
            "offset": 0
        }
    ],
    "apikey": "REDACTED",
    "skip_categories": [
        "selfpromo",
        "sponsor",
        "interaction",
        "music_offtopic",
        "preview",
        "exclusive_access",
        "filler",
        "hook"
    ],
    "channel_whitelist": [],
    "skip_count_tracking": true,
    "mute_ads": true,
    "skip_ads": true,
    "minimum_skip_length": 1,
    "auto_play": true,
    "join_name": "iSponsorBlockTV",
    "use_proxy": false,
    "sponsorblock_api_url": "https://sponsor.ajay.app/api/"
}
```

The two redacted bits are important and something to solve. They should be kep secrets and therefore shouldn't be placed in the Nix store. Usually I see two approaches to get around this:
- the applicariton can have a way to read secrets from files/env variables. This would require a code change in the application, so not immediately doable for us
- the entire configuration file is stored as a secret, config has an option of type `lib.types.path` pointing to it.

Any thoughts?
