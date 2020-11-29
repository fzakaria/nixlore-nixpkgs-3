From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Sun, 29 Nov 2020 02:42:26 +0000
Message-ID: <86683.rc532133554@nixpkgs.nixlore.dev>
In-Reply-To: <86683.patch.637df7cd2fda@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev> <86683.patch.637df7cd2fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#discussion_r532133554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniupnpc/default.nix b/pkgs/development/python-modules/miniupnpc/default.nix
> @@ -1,18 +1,14 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0ca94zz7sr2x57j218aypxqcwkr23n8js30f3yrvvqbg929nr93y";
> -  };
> +  inherit (miniupnpc_2) version src nativeBuildInputs patches doCheck;
>  
> -  meta = with stdenv.lib; {
> +  meta = {

```suggestion
  meta = with lib; {
```
