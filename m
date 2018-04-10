From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hubUnstable: init at 2.3.0-pre10
Date: Tue, 10 Apr 2018 08:54:42 +0000
Message-ID: <35044.rc180342365@nixpkgs.nixlore.dev>
In-Reply-To: <35044.rc168918296@nixpkgs.nixlore.dev>
References: <35044@nixpkgs.nixlore.dev> <35044.rc168918296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35044#discussion_r180342365
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
> @@ -1,40 +1,28 @@
> -{ stdenv, fetchgit, go, Security }:
> +{ stdenv, fetchgit, go, ronn, groff, utillinux, Security }:
>  
>  stdenv.mkDerivation rec {
>    name = "hub-${version}";
> -  version = "2.2.9";
> +  version = "2.3.0-pre10";

The last stable, 2.2.9, was released in Oct 2016. It is quite old.

2.3.0-pre10 was released in June 2017, so it's not exactly new either.

According to their [project board](https://github.com/github/hub/projects/1?fullscreen=true), I would say that a stable 2.3 is still a ways off. There's just one guy working on hub.

But the pre-release contains some very interesting features, and is fairly stable.

I understand the policy, and fully support it. But in this particular case, it's just a matter of upstream taking forever to produce something they want to label "stable".

Alternatively, @layus could submit a new package `hubUnstable` or somesuch thing.
