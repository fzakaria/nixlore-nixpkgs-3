From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: init at v2.23.0
Date: Thu, 16 May 2019 09:20:39 +0000
Message-ID: <61513.rc284614914@nixpkgs.nixlore.dev>
In-Reply-To: <61513.rc284459034@nixpkgs.nixlore.dev>
References: <61513@nixpkgs.nixlore.dev> <61513.rc284459034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61513#discussion_r284614914
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cfg = config.services.cryptpad;
> +in
> +{
> +  options.services.cryptpad = {
> +    enable = mkEnableOption "the Cryptpad service";
> +
> +    package = mkOption {
> +      default = pkgs.cryptpad;

Looks like I already commented: https://github.com/NixOS/nixpkgs/issues/50476#issuecomment-439534060
