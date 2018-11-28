From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document upgrading Ruby packages
Date: Wed, 28 Nov 2018 13:06:26 +0000
Message-ID: <51111.rc237075140@nixpkgs.nixlore.dev>
In-Reply-To: <51111.patch.6bda83a64dfe@nixpkgs.nixlore.dev>
References: <51111@nixpkgs.nixlore.dev> <51111.patch.6bda83a64dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51111#discussion_r237075140
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ruby.xml b/doc/languages-frameworks/ruby.xml
> @@ -50,6 +50,17 @@ bundlerEnv rec {
> [...]
> +  Updating Ruby packages can then be done like this:
> + </para>
> +
> +<screen>
> +<![CDATA[$ cd pkgs/servers/monitoring/sensu
> +$ nix-shell -p bundler --run 'bundle lock --update'
> +$ nix-shell -p bundix --run 'bundix'
> +}]]>

There is a dangling `}` brace here.
