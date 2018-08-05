From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tengine: init init at v2.2.2
Date: Sun, 05 Aug 2018 21:52:02 +0000
Message-ID: <44146.rc207749567@nixpkgs.nixlore.dev>
In-Reply-To: <44146.patch.5a25e1762810@nixpkgs.nixlore.dev>
References: <44146@nixpkgs.nixlore.dev> <44146.patch.5a25e1762810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44146#discussion_r207749567
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19954,6 +19954,11 @@ with pkgs;
>  
>    teeworlds = callPackage ../games/teeworlds { };
>  
> +  tengine = callPackage ../servers/http/tengine {
> +    stdenv = overrideCC stdenv gcc6;
> +    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders nginxModules.modsecurity-nginx];

`with nginxModules; [ rtmp dav ... ]`
