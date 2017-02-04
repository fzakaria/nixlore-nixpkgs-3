From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: init at 3.7.1
Date: Sat, 04 Feb 2017 07:31:57 +0000
Message-ID: <22426.rc99461742@nixpkgs.nixlore.dev>
In-Reply-To: <22426.rc99461400@nixpkgs.nixlore.dev>
References: <22426@nixpkgs.nixlore.dev> <22426.rc99461400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22426#discussion_r99461742
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    icon = "squirrel-sql";
> +  };
> +
> +  meta = {
> +    description = "Universal SQL Client";
> +    homepage = http://squirrel-sql.sourceforge.net/;
> +    license = stdenv.lib.licenses.lgpl21;
> +    platforms = [ "i686-linux" "x86_64-linux" ];

Good catch, thanks.  `linux` seems appropriate.  mysql_jdbc and postgresql_jdbc use `platforms.unix` so I could see using that too, if that's recommended for Java packages.
