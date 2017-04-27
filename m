From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Shibboleth Service Provider
Date: Thu, 27 Apr 2017 10:10:23 +0000
Message-ID: <25255.rc113660629@nixpkgs.nixlore.dev>
In-Reply-To: <25255.patch.dfcc8dd48c06@nixpkgs.nixlore.dev>
References: <25255@nixpkgs.nixlore.dev> <25255.patch.dfcc8dd48c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25255#discussion_r113660629
X-GitHub-Login: Mic92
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

I see it a little problematic to add new variant for every nginx module combination we have. Either we have an nginx packet, that includes the most modules (`nginxFull`) we have or a version, which makes use of nginx [dynamic modules](https://www.nginx.com/blog/dynamic-modules-nginx-1-9-11/) architecture, where plugins become a shared library. If somebody wants a custom build, it is always possible to do `nginx.override { modules = [ ... ]; }` in `configuration.nix`.
