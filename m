From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: init at v2.23.0
Date: Wed, 15 May 2019 21:29:28 +0000
Message-ID: <61513.rc284459034@nixpkgs.nixlore.dev>
In-Reply-To: <61513.patch.18ae1ecf0369@nixpkgs.nixlore.dev>
References: <61513@nixpkgs.nixlore.dev> <61513.patch.18ae1ecf0369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61513#discussion_r284459034
X-GitHub-Login: infinisil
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

I personally feel like we shouldn't add `package` options when there's no need to, but [not everyone feels the same](https://github.com/NixOS/nixpkgs/issues/50476).
