From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ksm: add option sleep
Date: Sat, 06 Jul 2019 07:09:02 +0000
Message-ID: <64355.rc300822843@nixpkgs.nixlore.dev>
In-Reply-To: <64355.rc300818300@nixpkgs.nixlore.dev>
References: <64355@nixpkgs.nixlore.dev> <64355.rc300818300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64355#discussion_r300822843
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ksm.nix b/nixos/modules/hardware/ksm.nix
> @@ -1,16 +1,31 @@
> [...]
> +in {
> +  options.hardware.ksm = {
> +    enable = mkEnableOption "Kernel Same-Page Merging";
> +    sleep = mkOption {
> +      type = types.nullOr types.int;
> +      default = null;
> +      description = ''
> +        How many milliseconds ksmd should sleep before next scan

Thanks! Fixed.
