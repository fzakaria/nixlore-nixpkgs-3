From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Fri, 30 Aug 2019 12:42:16 +0000
Message-ID: <67760.rc319494009@nixpkgs.nixlore.dev>
In-Reply-To: <67760.patch.fddc35fcdaca@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev> <67760.patch.fddc35fcdaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#discussion_r319494009
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentracing/default.nix b/pkgs/development/python-modules/opentracing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +#    ../env/bin/activate
> +#    make bootstrap
> +#    make test
> +#  '';
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
You can just use lib here if you put `lib` instead of `stdenv` in the function arguments at the top
