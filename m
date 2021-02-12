From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Fri, 12 Feb 2021 11:07:13 +0000
Message-ID: <71375.rc575147367@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc574941936@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc574941936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r575147367
X-GitHub-Login: Atemu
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
> +    maintainers = with lib.maintainers; [ raskin globin bb010g ];
> +    platforms = with lib.platforms; linux ++ darwin;

I don't think that last line would work.
