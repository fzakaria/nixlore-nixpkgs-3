From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Implemented vrrp-instance track scripts and track interfaces
Date: Fri, 04 May 2018 06:46:31 +0000
Message-ID: <39671.rc186000361@nixpkgs.nixlore.dev>
In-Reply-To: <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
References: <39671@nixpkgs.nixlore.dev> <39671.patch.41d4bd29acbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39671#discussion_r186000361
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -110,6 +152,14 @@ in
>          '';
>        };
>  
> +      enableScriptSecurity = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Don't run scripts configured to be run as root if any part of the path.

This should be "Don't run scripts configured to be run as root if any part of the path is writable by a non-root user."
