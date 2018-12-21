From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Fri, 21 Dec 2018 13:25:41 +0000
Message-ID: <32050.rc243580190@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.75bceb378fa3@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.75bceb378fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243580190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
> @@ -0,0 +1,71 @@
> [...]
> +  options = {
> +
> +    services.vdr = {
> +      enable = mkEnableOption "enable VDR. Please put config into ${libDir}.";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.vdr;

To fix the aarch64 build we also need a `defaultText = "pkgs.vdr"`.
