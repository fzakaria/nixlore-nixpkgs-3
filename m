From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undervolt: init at 0.2.5
Date: Mon, 16 Jul 2018 03:48:45 +0000
Message-ID: <43597.rc202569266@nixpkgs.nixlore.dev>
In-Reply-To: <43597.patch.f9a6c659b0e7@nixpkgs.nixlore.dev>
References: <43597@nixpkgs.nixlore.dev> <43597.patch.f9a6c659b0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43597#discussion_r202569266
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -0,0 +1,92 @@
> [...]
> +            ExecStart = ''
> +              ${pkgs.undervolt}/bin/undervolt --core ${toString cfg.core} --cache ${toString cfg.cache} --analogio ${toString cfg.analogio} --uncore ${toString cfg.uncore} --gpu ${toString cfg.gpu}
> +            '';
> +          };
> +          wantedBy = [
> +            "suspend.target"
> +            "hibernate.target"
> +            "hybrid-sleep.target"

Did you test this? Aren't those three targets activated before the actual suspend/sleep?

The `powerManagement.resumeCommands` option is probably more useful.
