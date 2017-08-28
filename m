From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] WIP: flexget: 2.10.40 -> 2.10.82
Date: Mon, 28 Aug 2017 07:40:11 +0000
Message-ID: <28615.rc135459418@nixpkgs.nixlore.dev>
In-Reply-To: <28615.rc135455158@nixpkgs.nixlore.dev>
References: <28615@nixpkgs.nixlore.dev> <28615.rc135455158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28615#discussion_r135459418
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/2.1.nix b/pkgs/development/python-modules/ansible/2.1.nix
> @@ -15,15 +15,15 @@
>  }:
>  
>  let
> -  jinja = jinja2.override rec {
> +  jinja = jinja2.overrideDerivation (old: rec {

Overriding within a derivation should indeed be prevented inside `python-packages.nix` to avoid multiple versions. But when you do override, I think `overridePythonAttrs` is typically most useful now.

I agree that `ansible` doesn't belong there, and if it would be moved the overriding wouldn't be an issue.
