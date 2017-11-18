From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system: make switch-to-configuration script pure
Date: Sat, 18 Nov 2017 22:41:10 +0000
Message-ID: <31805.rc151849814@nixpkgs.nixlore.dev>
In-Reply-To: <31805.patch.2f6148c7433c@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev> <31805.patch.2f6148c7433c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805#discussion_r151849814
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -83,6 +82,7 @@ let
>        done
>  
>        mkdir $out/bin
> +      export localeArchive=${lib.optionalString (pkgs.stdenv.isLinux or false) "${pkgs.glibcLocales}/lib/locale/locale-archive"}

This should use `"${config.i18n.glibcLocales}/lib/locale/locale-archive"` so the NixOS locale configuration options are respected.

And no need to make conditional for Linux.
