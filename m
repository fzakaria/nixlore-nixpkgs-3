From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Mon, 18 Jan 2021 17:27:04 +0000
Message-ID: <73720.rc559713790@nixpkgs.nixlore.dev>
In-Reply-To: <73720.r570680181@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev> <73720.r570680181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#discussion_r559713790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgsql_http.nix b/pkgs/servers/sql/postgresql/ext/pgsql_http.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/{lib,share/postgresql/extension}
> +
> +    cp *.so      $out/lib
> +    cp *.sql     $out/share/postgresql/extension
> +    cp *.control $out/share/postgresql/extension
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
