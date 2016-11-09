From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: init
Date: Wed, 09 Nov 2016 05:55:03 +0000
Message-ID: <20183.rc87136406@nixpkgs.nixlore.dev>
In-Reply-To: <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
References: <20183@nixpkgs.nixlore.dev> <20183.patch.2715222f0cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20183#discussion_r87136406
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -0,0 +1,81 @@
> [...]
> +    systemd.services.netdata = {
> +      description = "Real time performance monitoring";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = concatStringsSep "\n" (map (dir: ''
> +        test -d ${dir} || {
> +          echo "creating directory for netdata in ${dir}"
> +          mkdir -vp ${dir}

I believe you now should be able to remove the echo and enclosing conditional; `mkdir -vp` should achieve the same effect.
