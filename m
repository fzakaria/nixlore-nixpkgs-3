From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Fri, 10 Apr 2020 14:32:48 +0000
Message-ID: <82753.rc406784382@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc406330523@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc406330523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r406784382
X-GitHub-Login: kloenk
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

Did not saw the function. I'm trying to build it, but I can't get it to work with the patchShebangAuto function. Will commit my current Work, so maybe someone can show my what I did wrong.
