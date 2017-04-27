From: "jammerful" <jammerful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Shibboleth Service Provider
Date: Thu, 27 Apr 2017 14:48:11 +0000
Message-ID: <25255.rc113716116@nixpkgs.nixlore.dev>
In-Reply-To: <25255.rc113660629@nixpkgs.nixlore.dev>
References: <25255@nixpkgs.nixlore.dev> <25255.rc113660629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25255#discussion_r113716116
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10835,6 +10835,10 @@ with pkgs;
>  
>    nginxModules = callPackage ../servers/http/nginx/modules.nix { };
>  
> +  nginxShibboleth = callPackage ../servers/http/nginx/stable.nix {
> +    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders nginxModules.shibboleth ];
> +  };

@Mic92 @copumpkin I would like to have dynamic module support as well, but the nginx generic.nix currently doesn't seem to have dynamic module compilation support:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/nginx/generic.nix#L48 which is not "--add-dynmaic-module".

I'd typically do an override, but this is for an elastic fleet of servers, and can't have to re-compile nginx on every server.
