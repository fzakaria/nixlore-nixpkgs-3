From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: init at 3.7.1
Date: Sat, 04 Feb 2017 07:32:31 +0000
Message-ID: <22426.rc99461747@nixpkgs.nixlore.dev>
In-Reply-To: <22426.rc99461600@nixpkgs.nixlore.dev>
References: <22426@nixpkgs.nixlore.dev> <22426.rc99461600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22426#discussion_r99461747
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    for pkg in ${builtins.concatStringsSep " " drivers}; do
> +      if test -n "$cp"; then
> +        cp="$cp:"
> +      fi
> +      cp="$cp"$(echo $pkg/share/java/*.jar | tr ' ' :)
> +    done
> +    makeWrapper $out/share/squirrel-sql/squirrel-sql.sh $out/bin/squirrel-sql \
> +      --set CLASSPATH "$cp"

Yes, I had jdk in systemPackages and missed this.  Thanks.
