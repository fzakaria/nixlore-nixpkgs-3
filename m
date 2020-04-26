From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sun, 26 Apr 2020 06:14:14 +0000
Message-ID: <85862.rc415228073@nixpkgs.nixlore.dev>
In-Reply-To: <85862.rc414128605@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.rc414128605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r415228073
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-skip-check-logs-path.patch b/pkgs/servers/http/nginx/nix-skip-check-logs-path.patch
> @@ -0,0 +1,27 @@
> [...]
> +index d884487..dccc411 100644
> +--- a/auto/install
> ++++ b/auto/install
> +@@ -148,12 +148,6 @@ install:	build $NGX_INSTALL_PERL_MODULES
> + 		|| cp conf/nginx.conf '\$(DESTDIR)$NGX_CONF_PATH'
> + 	cp conf/nginx.conf '\$(DESTDIR)$NGX_CONF_PREFIX/nginx.conf.default'
> + 
> +-	test -d '\$(DESTDIR)`dirname "$NGX_PID_PATH"`' \\

Did not find another variant
