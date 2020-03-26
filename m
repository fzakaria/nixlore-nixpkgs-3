From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 04:10:23 +0000
Message-ID: <83406.rc398307257@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398307257
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,112 @@
> [...]
> +{
> +  options = {
> +    services.pixiecore = {
> +      enable = mkEnableOption "Pixiecore";
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

```suggestion
        default = false;
```

Except for ssh, no port should be opened by enabling a service. (If another module does, it should be fixed.)
