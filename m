From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Sun, 17 Nov 2019 01:51:03 +0000
Message-ID: <58526.rc347114430@nixpkgs.nixlore.dev>
In-Reply-To: <58526.r317997016@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev> <58526.r317997016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#discussion_r347114430
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -146,6 +156,21 @@ in
>        '';
>      };
>  
> +    networking.dhcpcd.wait = mkOption {
> +      type = types.enum [ "background" "any" "IPv4" "IPv6" "both" "if-carrier-up" ];

```suggestion
      type = types.enum [ "background" "any" "ipv4" "ipv6" "both" "if-carrier-up" ];
```

Small nitpick: We're already using lowercase `ipv4` and `ipv6` (lowercase) in the module system so I think we should also use the lowercase spelling here for consistency.
