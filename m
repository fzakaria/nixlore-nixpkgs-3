From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: init
Date: Thu, 10 Nov 2016 08:15:10 +0000
Message-ID: <20183.rc87345345@nixpkgs.nixlore.dev>
In-Reply-To: <20183.rc87315864@nixpkgs.nixlore.dev>
References: <20183@nixpkgs.nixlore.dev> <20183.rc87315864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20183#discussion_r87345345
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.netdata = {
> +      description = "Real time performance monitoring";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = concatStringsSep "\n" (map (dir: ''
> +        test -d ${dir} || mkdir -vp ${dir}

Done. Thanks @fpletz
