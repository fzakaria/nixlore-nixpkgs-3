From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Shibboleth Service Provider
Date: Thu, 27 Apr 2017 13:23:30 +0000
Message-ID: <25255.rc113693481@nixpkgs.nixlore.dev>
In-Reply-To: <25255.rc113660629@nixpkgs.nixlore.dev>
References: <25255@nixpkgs.nixlore.dev> <25255.rc113660629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25255#discussion_r113693481
X-GitHub-Login: copumpkin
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

Do we have machinery that uses nginx dynamic modules in nixpkgs today? I too would like to use this and it seems unfortunate for all of us to have to compile nginx ourselves.
