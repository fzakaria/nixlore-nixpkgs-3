From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: 855c18b -> 1.1
Date: Fri, 09 Jun 2017 12:58:08 +0000
Message-ID: <26296.rc121119396@nixpkgs.nixlore.dev>
In-Reply-To: <26296.rc120861089@nixpkgs.nixlore.dev>
References: <26296@nixpkgs.nixlore.dev> <26296.rc120861089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26296#discussion_r121119396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -22,19 +22,9 @@ in {
>  
>      environment.systemPackages = [ pkgs.autorandr ];
>  
> -    # systemd.unitPackages = [ pkgs.autorandr ];
> +    systemd.packages = [ pkgs.autorandr ];

@Mic92 You will need to manually configure autorandr to make use of it. Default is often created as a symlink to desired be-default profile https://github.com/phillipberndt/autorandr#how-to-use
