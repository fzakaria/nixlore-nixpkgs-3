From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 09:38:57 +0000
Message-ID: <44556.rc208163810@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208010461@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208010461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208163810
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -0,0 +1,163 @@
> [...]
> +      description = "Initialize the cfssl CA";
> +      wantedBy    = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User             = "cfssl";
> +        Type             = "oneshot";
> +        WorkingDirectory = config.services.cfssl.dataDir;
> +      };
> +      script = with pkgs; ''

Done. https://github.com/NixOS/nixpkgs/pull/44556/commits/a94946e1505852aa7d8e0e7700af74e38c38819b
