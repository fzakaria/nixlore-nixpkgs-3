From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: init at 0.1.35
Date: Wed, 12 Jun 2019 21:55:53 +0000
Message-ID: <63041.rc293133978@nixpkgs.nixlore.dev>
In-Reply-To: <63041.patch.66ee3ae31f27@nixpkgs.nixlore.dev>
References: <63041@nixpkgs.nixlore.dev> <63041.patch.66ee3ae31f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63041#discussion_r293133978
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/eksctl/default.nix b/pkgs/tools/admin/eksctl/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:

```suggestion
{ lib, buildGoPackage, fetchFromGitHub }:
```
If you're only using `stdenv.lib` you might as well just use `lib` directly here.
