From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sun, 23 Oct 2016 08:24:45 +0000
Message-ID: <19392.rc84592042@nixpkgs.nixlore.dev>
In-Reply-To: <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
References: <19392@nixpkgs.nixlore.dev> <19392.patch.31a5b0d2e3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392#discussion_r84592042
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafaxp.nix b/nixos/modules/services/networking/hylafaxp.nix
> @@ -0,0 +1,262 @@
> [...]
> +
> +      services =
> +      let
> +        mkFaxgettyService = dev:
> +          assert dev != "";
> +          nameValuePair "hylafaxp-faxgetty-${dev}" {
> +            description = "faxgetty ${dev}: HylaFAX+ front-door process";
> +            after = optionals (dev!="dummy") [ "hylafaxp-setup.service" "hylafaxp-faxq.service" "${dev}.device" ];

@Mic92 This one sucks but I'm not sure how to clean it up.

I'd like to condition this entire let..in.. construct by config.services.hylafaxp.devs and move the error message*\* to the setupscript.

It's quite ugly and convoluted in an already complex structure but I don't know how to do the condition so I ended up recycling the unit to display the error so the unit won't be a total waste.

Similarly, there are also a few setupScript config.services.hylafaxp.devs if statements I'm not particularly happy about.

*\* letting the user know they should run faxsetup and update config.services.hylafaxp.devs accordingly
