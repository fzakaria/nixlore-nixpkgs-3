From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Mon, 18 Jan 2021 22:43:55 +0000
Message-ID: <71375.rc559823720@nixpkgs.nixlore.dev>
In-Reply-To: <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r559823720
X-GitHub-Login: SuperSandro2000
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

```suggestion
    maintainers = with lib.maintainers; [ raskin globin bb010g ];
    platforms = with lib.platforms; linux ++ darwin;
```
Why are you not doing this?
