From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modules/hyperv-guest: improvements
Date: Wed, 01 Apr 2020 08:13:23 +0000
Message-ID: <83928.rc401432757@nixpkgs.nixlore.dev>
In-Reply-To: <83928.patch.5b28292c8076@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev> <83928.patch.5b28292c8076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928#discussion_r401432757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -109,13 +334,28 @@ in
> [...]
>          wantedBy = [ "multi-user.target" ];
> -        after = [ "network.target" ];
> +        after = [ "network.target" "xrdp-sesman.service" ];
>          description = "xrdp daemon";
> -        requires = [ "xrdp-sesman.service" ];
>          preStart = ''
> +          # create run directory
> +          mkdir -p /run/xrdp

```
serviceConfig.RuntimeDirectory = "xrdp";
```
