From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Wed, 25 Mar 2020 09:24:01 +0000
Message-ID: <83166.rc397709805@nixpkgs.nixlore.dev>
In-Reply-To: <83166.patch.5291925fd248@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev> <83166.patch.5291925fd248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#discussion_r397709805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -417,7 +428,9 @@ in
>            ++ optionals cfg.distributedBuilds [ pkgs.gzip ];
>  
>          environment = cfg.envVars
> -          // { CURL_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt"; }
> +          // { CURL_CA_BUNDLE = "/etc/ssl/certs/ca-certificates.crt";
> +               TMPDIR = "${cfg.buildLocation}";

```suggestion
               TMPDIR = cfg.buildLocation;
```
