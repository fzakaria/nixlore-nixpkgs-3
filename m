From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] One way to do other types of services
Date: Thu, 25 May 2017 10:05:09 +0000
Message-ID: <26075.rc118455819@nixpkgs.nixlore.dev>
In-Reply-To: <26075.rc118426668@nixpkgs.nixlore.dev>
References: <26075@nixpkgs.nixlore.dev> <26075.rc118426668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26075#discussion_r118455819
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/hologram-server.nix b/nixos/modules/services/security/hologram-server.nix
> @@ -94,9 +96,15 @@ in {
>        after       = [ "network.target" ];
>        wantedBy    = [ "multi-user.target" ];
>  
> -      serviceConfig = {
> -        ExecStart = "${pkgs.hologram.bin}/bin/hologram-server --debug --conf ${cfgFile}";
> -      };
> +      inherit script;

For my launchd modules I added [`command`](https://github.com/LnL7/nix-darwin/blob/master/modules/launchd/default.nix#L50-L54) which defaults to a writeScript if a script is defined.
