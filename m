From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Thu, 09 Aug 2018 16:34:06 +0000
Message-ID: <44556.rc208997742@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208997742
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,194 @@
> [...]
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      inherit preStart;
> +
> +      serviceConfig = {
> +        Restart = "always";
> +        RestartSec = "10s";
> +        ExecStart = "${pkgs.certmgr}/bin/certmgr -f ${certmgrYaml}";

Almost missed this, but very important:

Like this, this service is running as root, which should be avoided (also see #41092). Check out the `DynamicUser` and `RuntimeDirectory` systemd options, they should probably suffice.
