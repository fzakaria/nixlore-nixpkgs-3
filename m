From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Fri, 12 Feb 2021 01:33:47 +0000
Message-ID: <71375.rc574941936@nixpkgs.nixlore.dev>
In-Reply-To: <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r574941936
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
> +    maintainers = with lib.maintainers; [ raskin globin bb010g ];
> +    platforms = with lib.platforms; linux ++ darwin;

```suggestion
  meta = with lib; {
    description = ''A lightweight and flexible command-line JSON processor'';
    downloadPage = "https://stedolan.github.io/jq/download/";
    homepage = "https://stedolan.github.io/jq/";
    license = licenses.mit;
    maintainers = with maintainers; [ raskin globin bb010g ];
    platforms = platforms.unix;
```
