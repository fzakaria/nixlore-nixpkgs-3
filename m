From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 10:44:49 +0000
Message-ID: <27379.rc127431251@nixpkgs.nixlore.dev>
In-Reply-To: <27379.patch.b39ae73423ee@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.patch.b39ae73423ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127431251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9938,24 +9938,7 @@ in {
> [...]
> -    meta = {
> -      description = "A generic tagging application for Django projects";
> -      homepage = https://github.com/Fantomas42/django-tagging;
> -    };
> -  };
> +  django_tagging = callPackage ../development/python-modules/django_tagging { };
>  
>    django_tagging_0_3 = self.django_tagging.override (attrs: rec {

This should be probably changed to  

```
django_tagging_0_3 = self.django_tagging.overrideDerivation (attrs: rec {
```
