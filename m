From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeronet: init at 0.6.0
Date: Thu, 23 Nov 2017 11:40:38 +0000
Message-ID: <31910.rc152779701@nixpkgs.nixlore.dev>
In-Reply-To: <31910.patch.c0e77c0e789c@nixpkgs.nixlore.dev>
References: <31910@nixpkgs.nixlore.dev> <31910.patch.c0e77c0e789c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31910#discussion_r152779701
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,527 @@
> [...]
> +
> +      users.groups."${cfg.group}" = {};
> +
> +      systemd.services.zeronet = {
> +        enable = true;
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig.ExecStart  = "${pkgs.zeronet}/bin/zeronet.py --conf_file ${configFile}";

Executables should not have an extension, and especially in the case of Python where it would create bytecode.
