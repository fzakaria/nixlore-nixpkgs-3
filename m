From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: 2019-09-19 -> 2020-02-22
Date: Thu, 27 Feb 2020 22:14:08 +0000
Message-ID: <81034.rc385402455@nixpkgs.nixlore.dev>
In-Reply-To: <81034.rc385369977@nixpkgs.nixlore.dev>
References: <81034@nixpkgs.nixlore.dev> <81034.rc385369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81034#discussion_r385402455
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -471,6 +471,7 @@ self: super: {
>    });
>  
>    youcompleteme = super.youcompleteme.overrideAttrs(old: {
> +    disabled = !python.isPy3k;

Sounds good.  Didn't realize it was `buildPython` specific.
