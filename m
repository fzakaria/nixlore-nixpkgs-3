From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 24 Aug 2018 13:20:22 +0000
Message-ID: <44842.rc212625718@nixpkgs.nixlore.dev>
In-Reply-To: <44842.rc209245065@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.rc209245065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212625718
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +in with lib; {
> +  options.services.zeronet = {
> +    enable = mkEnableOption "zeronet";
> +
> +    dataDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/zeronet";

This could slow down startup, but we can also wait for someone to complain: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r212624861
