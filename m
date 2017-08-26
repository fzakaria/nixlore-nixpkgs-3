From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add ModSecurity Nginx Connector
Date: Sat, 26 Aug 2017 13:46:07 +0000
Message-ID: <28545.rc135389214@nixpkgs.nixlore.dev>
In-Reply-To: <28545.patch.464be5ffe09d@nixpkgs.nixlore.dev>
References: <28545@nixpkgs.nixlore.dev> <28545.patch.464be5ffe09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28545#discussion_r135389214
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11273,6 +11273,16 @@ with pkgs;
> [...]
> +    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders modsecurity-beta ];
> +  };
> +
> +  nginxMainlineModSecurity-beta = callPackage ../servers/http/nginx/mainline.nix {
> +    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders modsecurity-beta ];
> +  };
> +
> +  libmodsecurity = callPackage ../tools/security/libmodsecurity { };

Looks like this PR depends on #28544
