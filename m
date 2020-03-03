From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mssql-server: init at 15.0.4003.23-3
Date: Tue, 03 Mar 2020 20:13:17 +0000
Message-ID: <80609.rc387267272@nixpkgs.nixlore.dev>
In-Reply-To: <80609.rc386521501@nixpkgs.nixlore.dev>
References: <80609@nixpkgs.nixlore.dev> <80609.rc386521501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80609#discussion_r387267272
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mssql/server/default.nix b/pkgs/servers/sql/mssql/server/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    runHook preInstall
> +    rpmextract $src
> +    mkdir -p $out/bin
> +    mv opt $out
> +    mv usr $out
> +    fix_bash() 
> +    {
> +      substituteInPlace $1 \

Looking at the source, I don't think I can do that:
```
substituteInPlace() {
    local fileName="$1"
    shift
    substitute "$fileName" "$fileName" "$@"
}
```
