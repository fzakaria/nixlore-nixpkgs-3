From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd/wordpress: copy plugins and themes instead of symlinking
Date: Sun, 06 Jan 2019 16:52:15 +0000
Message-ID: <53399.rc245514900@nixpkgs.nixlore.dev>
In-Reply-To: <53399.rc245502376@nixpkgs.nixlore.dev>
References: <53399@nixpkgs.nixlore.dev> <53399.rc245502376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53399#discussion_r245514900
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/wordpress.nix b/nixos/modules/services/web-servers/apache-httpd/wordpress.nix
> @@ -85,10 +85,10 @@ let
>        # remove bundled themes(s) coming with wordpress
>        rm -Rf $out/wp-content/themes/*
>  
> -      # symlink additional theme(s)
> -      ${concatMapStrings (theme: "ln -s ${theme} $out/wp-content/themes/${theme.name}\n") config.themes}
> -      # symlink additional plugin(s)
> -      ${concatMapStrings (plugin: "ln -s ${plugin} $out/wp-content/plugins/${plugin.name}\n") (config.plugins) }
> +      # hard link additional theme(s)

Done
