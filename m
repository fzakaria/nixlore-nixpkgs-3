From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 07:14:07 +0000
Message-ID: <66346.rc312354627@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312354627
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/zope2.nix b/nixos/modules/services/web-servers/zope2.nix
> @@ -52,7 +52,7 @@ let
>              </blobstorage>
>            </zodb_db>
>            '';
> -        type = types.string;
> +        type = types.str;

it is kinda XML, but it is still extensible, accroding to https://github.com/kiorky/plone2/blob/master/etc/zope.conf.in
```suggestion
        type = types.lines;
```
