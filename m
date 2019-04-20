From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cleanup redundant text in modules utilizing mkEnableOption
Date: Sat, 20 Apr 2019 10:51:02 +0000
Message-ID: <59911.rc277131448@nixpkgs.nixlore.dev>
In-Reply-To: <59911.patch.fdf15dcecba0@nixpkgs.nixlore.dev>
References: <59911@nixpkgs.nixlore.dev> <59911.patch.fdf15dcecba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59911#discussion_r277131448
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
> @@ -7,7 +7,7 @@ let
>  in
>  {
>    options.services.oxidized = {
> -    enable = mkEnableOption "the oxidized configuation backup service.";
> +    enable = mkEnableOption "the oxidized configuation backup service";

Just noticed this:
```suggestion
    enable = mkEnableOption "the oxidized configuration backup service";
```
