From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Fri, 10 Apr 2020 14:38:56 +0000
Message-ID: <82753.rc406787002@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc406330523@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc406330523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r406787002
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/engelsystem/default.nix b/pkgs/servers/web-apps/engelsystem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  extraInit = writeText "costum-php.ini" ''
> +    extension=${phpExtensions.json}/lib/php/extensions/json.so
> +    extension=${phpExtensions.filter}/lib/php/extensions/filter.so
> +    extension=${phpExtensions.mysqlnd}/lib/php/extensions/mysqlnd.so
> +    extension=${phpExtensions.mysqli}/lib/php/extensions/mysqli.so
> +    extension=${phpExtensions.pdo}/lib/php/extensions/pdo.so
> +    extension=${phpExtensions.pdo_mysql}/lib/php/extensions/pdo_mysql.so
> +  '';

No problem, it's a very recent development :) It doesn't work because of a bug in the version of nixpkgs you're using. If you rebase, it should work.
