From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Mon, 18 Jan 2021 17:40:36 +0000
Message-ID: <73720.rc559720175@nixpkgs.nixlore.dev>
In-Reply-To: <73720.rc559713992@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev> <73720.rc559713992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#discussion_r559720175
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgsql_http.nix b/pkgs/servers/sql/postgresql/ext/pgsql_http.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pgsql_http";
> +  version = "v1.3.1";
> +
> +  buildInputs = [ curl postgresql ];
> +
> + src = fetchGit {
> +    url = "git://github.com/pramsey/pgsql-http";

why? fetchGit is a builtin, what's wrong with using it?
