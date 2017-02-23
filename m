From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: update + module plugin support
Date: Thu, 23 Feb 2017 09:15:13 +0000
Message-ID: <23082.rc102668328@nixpkgs.nixlore.dev>
In-Reply-To: <23082.patch.742092280623@nixpkgs.nixlore.dev>
References: <23082@nixpkgs.nixlore.dev> <23082.patch.742092280623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23082#discussion_r102668328
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2007,7 +2007,9 @@ with pkgs;
>  
>    grails = callPackage ../development/web/grails { jdk = null; };
>  
> -  graylog = callPackage ../tools/misc/graylog { };
> +  graylogPlugins = recurseIntoAttrs (
> +    callPackage ../tools/misc/graylog/plugins.nix { }
> +  };

Did you remove `graylog` here by accident? Also parentheses seems not to match.
