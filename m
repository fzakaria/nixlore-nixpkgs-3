From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: init
Date: Tue, 08 Nov 2016 22:30:18 +0000
Message-ID: <20183.rc87098876@nixpkgs.nixlore.dev>
In-Reply-To: <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
References: <20183@nixpkgs.nixlore.dev> <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20183#discussion_r87098876
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -0,0 +1,77 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.netdata = {
> +      description = "Real time performance monitoring";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = concatStringsSep "\n" (map (dir: ''
> +        test -d ${dir} || {
> +          echo "creating directory for netdata in ${dir}"

Alternatively, you could do `mkdir -vp` which will print a message iff the directory is created.
