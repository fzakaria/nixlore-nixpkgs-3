From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Sun, 29 Dec 2019 23:29:23 +0000
Message-ID: <73767.rc361878803@nixpkgs.nixlore.dev>
In-Reply-To: <73767.rc361042422@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.rc361042422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r361878803
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,84 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      startAt = "weekly";
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${pkgs.geoipupdate}/bin/geoipupdate -d /var/lib/GeoIP -f ${configFile}";
> +
> +        ProtectHome = true;

Oh yes I forgot that :( as well as PrivateTmp
