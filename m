From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: init at v2.23.0
Date: Thu, 16 May 2019 09:14:03 +0000
Message-ID: <61513.rc284612060@nixpkgs.nixlore.dev>
In-Reply-To: <61513.rc284459187@nixpkgs.nixlore.dev>
References: <61513@nixpkgs.nixlore.dev> <61513.rc284459187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61513#discussion_r284612060
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,50 @@
> [...]
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Environment = [
> +          "CRYPTPAD_CONFIG=${cfg.configPath}"
> +          "HOME=%S/cryptpad"
> +        ];
> +        ExecStart = "${pkgs.cryptpad}/bin/cryptpad";

thanks, fixed
