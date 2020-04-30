From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: Patch loader for $WORDPRESS_CONFIG
Date: Thu, 30 Apr 2020 11:59:15 +0000
Message-ID: <86377.rc417957056@nixpkgs.nixlore.dev>
In-Reply-To: <86377.rc417940811@nixpkgs.nixlore.dev>
References: <86377@nixpkgs.nixlore.dev> <86377.rc417940811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86377#discussion_r417957056
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -9,6 +9,9 @@ stdenv.mkDerivation rec {
>      sha256 = "10zjgbr96ri87r5v7860vg5ndbnjfhjhily4m9nyl60f1lbjdhrr";
>    };
>  
> +  # exposes $WORDPRESS_CONFIG variable to configure wp-config.php path
> +  patches = [ ./wordpress-wp-config.patch ];

possible already open feature requests for that: https://core.trac.wordpress.org/ticket/41783, https://core.trac.wordpress.org/ticket/41710
