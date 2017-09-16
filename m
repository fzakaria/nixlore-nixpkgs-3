From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: 2017-06-01 -> 2017-08-24
Date: Sat, 16 Sep 2017 12:51:05 +0000
Message-ID: <29435.rc139286254@nixpkgs.nixlore.dev>
In-Reply-To: <29435.patch.d15c019edd15@nixpkgs.nixlore.dev>
References: <29435@nixpkgs.nixlore.dev> <29435.patch.d15c019edd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29435#discussion_r139286254
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -46,6 +49,8 @@ buildPythonPackage {
>      (cd apidocs && make html && cp -r _build $doc)
>      '';
>  
> +  doCheck = if gui then true else false;
> +

I think python2 is no longer supported. `./bin/arelle` is python3-only and https://github.com/Arelle/Arelle/blob/master/setup.py#L424 only lists python3
