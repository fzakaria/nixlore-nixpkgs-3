From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] One way to do other types of services
Date: Thu, 25 May 2017 06:31:25 +0000
Message-ID: <26075.rc118426668@nixpkgs.nixlore.dev>
In-Reply-To: <26075.patch.85681034c8b3@nixpkgs.nixlore.dev>
References: <26075@nixpkgs.nixlore.dev> <26075.patch.85681034c8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26075#discussion_r118426668
X-GitHub-Login: Mic92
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

I would keep `serviceConfig.ExecStart = script;` as direct commands are more transparent to the user (ex: there are visible in systemctl status). Otherwise the user has to look at the content of the script file.
