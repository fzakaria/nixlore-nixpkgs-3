From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skanlite: init at 2.0.1
Date: Sat, 09 Sep 2017 22:25:41 +0000
Message-ID: <29060.rc137936619@nixpkgs.nixlore.dev>
In-Reply-To: <29060@nixpkgs.nixlore.dev>
References: <29060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29060#discussion_r137936619
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,9 +1,9 @@
>  { callPackage, fetchurl, ... } @ args:
>  
>  callPackage ./generic.nix (args // rec {
> -  version = "1.0.25";
> +  version = "1.0.27";
>    src = fetchurl {
> -    sha256 = "0b3fvhrxl4l82bf3v0j47ypjv6a0k5lqbgknrq1agpmjca6vmmx4";
> +    sha256 = "1j9nbqspaj0rlgalafb5z6r606k0i22kz0rcpd744p176yzlfdr9";

When I tried it on my system, I actually had to revert the hash back to its previous version.

So oddly the following combination worked for me:

```
version = "1.0.27";
   src = fetchurl {
   sha256 = "0b3fvhrxl4l82bf3v0j47ypjv6a0k5lqbgknrq1agpmjca6vmmx4";
```
