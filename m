From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Fri, 10 Aug 2018 12:39:40 +0000
Message-ID: <44842.rc209245065@nixpkgs.nixlore.dev>
In-Reply-To: <44842.patch.9151f6960659@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.patch.9151f6960659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r209245065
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

Is this service expected to store a larger number of files?
