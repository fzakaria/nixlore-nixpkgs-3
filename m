From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add ModSecurity Nginx Connector
Date: Sat, 26 Aug 2017 09:49:01 +0000
Message-ID: <28545.rc135385893@nixpkgs.nixlore.dev>
In-Reply-To: <28545.rc135337921@nixpkgs.nixlore.dev>
References: <28545@nixpkgs.nixlore.dev> <28545.rc135337921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28545#discussion_r135385893
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11273,6 +11273,16 @@ with pkgs;
>      modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders nginxModules.shibboleth ];
>    };
>  
> +  nginxStableModSecurity-beta = callPackage ../servers/http/nginx/stable.nix {
> +    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders modsecurity-beta ];

I agree with @danbst. See [here](https://nixos.org/nixos/manual/#sec-customising-packages) how this can be done.
