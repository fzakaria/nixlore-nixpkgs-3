From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] WIP: flexget: 2.10.40 -> 2.10.82
Date: Mon, 28 Aug 2017 07:21:31 +0000
Message-ID: <28615.rc135456560@nixpkgs.nixlore.dev>
In-Reply-To: <28615.rc135455158@nixpkgs.nixlore.dev>
References: <28615@nixpkgs.nixlore.dev> <28615.rc135455158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28615#discussion_r135456560
X-GitHub-Login: Mic92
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

Is this recommend inside python-modules? Also after all ansible should not be here after all.
