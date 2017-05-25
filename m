From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] One way to do other types of services
Date: Thu, 25 May 2017 17:59:07 +0000
Message-ID: <26075.rc118545196@nixpkgs.nixlore.dev>
In-Reply-To: <26075.rc118404931@nixpkgs.nixlore.dev>
References: <26075@nixpkgs.nixlore.dev> <26075.rc118404931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26075#discussion_r118545196
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/hologram-server.nix b/nixos/modules/services/security/hologram-server.nix
> @@ -94,9 +96,15 @@ in {
> [...]
>  
> -      serviceConfig = {
> -        ExecStart = "${pkgs.hologram.bin}/bin/hologram-server --debug --conf ${cfgFile}";
> -      };
> +      inherit script;
> +    };
> +
> +    docker-containers.hologram-server = {

I'm not sure if we should put those options into the top-level but I love the basic idea!
