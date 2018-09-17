From: "jdx" <jdx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroku: 5.6.32 -> 7.16.0
Date: Mon, 17 Sep 2018 20:42:46 +0000
Message-ID: <46804.rc218220149@nixpkgs.nixlore.dev>
In-Reply-To: <46804.patch.db571e9b7881@nixpkgs.nixlore.dev>
References: <46804@nixpkgs.nixlore.dev> <46804.patch.db571e9b7881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46804#discussion_r218220149
X-GitHub-Login: jdx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
> @@ -1,70 +1,32 @@
> [...]
> +    substituteInPlace $out/share/heroku/bin/run \
> +      --replace "/usr/bin/env node" "${nodejs}/bin/node"
> +    makeWrapper $out/share/heroku/bin/run $out/bin/heroku \
> +      --set HEROKU_DISABLE_AUTOUPDATE 1
>    '';
> +
> +  meta = {
> +    homepage = https://toolbelt.heroku.com;

should be cli.heroku.com (though this does redirect to the same place, we just don't use the "toolbelt" brand anymore)
