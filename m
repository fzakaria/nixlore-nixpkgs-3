From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Tue, 19 Jan 2021 20:44:01 +0000
Message-ID: <71375.rc560483289@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc559823720@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc559823720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r560483289
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,44 +1,98 @@
> [...]
> -    downloadPage = "http://stedolan.github.io/jq/download/";
> +  meta = {
> +    description = ''A lightweight and flexible command-line JSON processor'';
> +    downloadPage = "https://stedolan.github.io/jq/download/";
> +    homepage = "https://stedolan.github.io/jq/";
> +    license = lib.licenses.mit;
> +    maintainers = let m = lib.maintainers; in [ m.raskin m.globin m.bb010g ];
> +    platforms = let p = lib.platforms; in p.linux ++ p.darwin;

Old pattern, sorry, I'll fix that up.
