From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Wed, 09 Sep 2020 16:17:41 +0000
Message-ID: <84246.rc485741838@nixpkgs.nixlore.dev>
In-Reply-To: <84246.r485178853@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.r485178853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r485741838
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.0.0.nix b/pkgs/servers/http/couchdb/3.0.0.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/couch/rebar.config.script --replace '/usr/include/mozjs-68' "${spidermonkey.dev}/include/mozjs-68"
> +
> +    patch bin/rebar <<EOF
> +    1c1
> +    < #!/usr/bin/env escript
> +    ---
> +    > #!${coreutils}/bin/env escript

why going through `env` instead of directly `#!${pkgs.erlang}/bin/escript`?
