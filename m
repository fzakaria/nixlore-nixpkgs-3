From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 04:12:02 +0000
Message-ID: <83406.rc398307634@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398307634
X-GitHub-Login: danderson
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

(chanelling IRC discussion) Default here should be false. Except SSH, NixOS doesn't openFirewall by default, even if the module is enabled.
