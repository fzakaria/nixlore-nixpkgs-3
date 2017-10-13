From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convox: init at 20171002150509
Date: Fri, 13 Oct 2017 02:36:44 +0000
Message-ID: <30377.rc144454562@nixpkgs.nixlore.dev>
In-Reply-To: <30377.patch.3f55063c2814@nixpkgs.nixlore.dev>
References: <30377@nixpkgs.nixlore.dev> <30377.patch.3f55063c2814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30377#discussion_r144454562
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convox/default.nix b/pkgs/development/tools/convox/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, fetchurl, buildGoPackage }:

I think it's more common or idiomatic to put `stdenv` instead of `lib` directly. Your `meta` then becomes:

``` nix
{
  meta = with stdenv.lib; {
    description = "Open-source PaaS";
    homepage = https://convox.com;
    license = licenses.asl20;
    maintainers = with maintainers; [ shosti ];
    platforms = with platforms; linux ++ darwin;
  };
}
```
