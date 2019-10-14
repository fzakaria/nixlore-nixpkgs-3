From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:15:38 +0000
Message-ID: <71105.rc334388771@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334380140@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334380140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334388771
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +              autostart = mkOption {
> +                type = types.bool;
> +                default = true;
> +                example = false;
> +                description = "Whether the PPP session is automatically started at boot time.";
> +              };
> +
> +              config = mkOption {

pppd configurations are a bit unusual compared to more modern configs, so I'm not sure if it fits cleanly inside a structured config. For example, here's my pppd config:

```
plugin rp-pppoe.so eno1
name "redacted-isp-username"
noipdefault
persist
defaultroute
hide-password
noauth
```

I'm not sure how I would convert this to a structured config, given the irregular shape. Do you have a suggestion?
