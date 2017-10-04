From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: Fix locale problem on NixOS
Date: Wed, 04 Oct 2017 16:34:07 +0000
Message-ID: <30064.rc142723887@nixpkgs.nixlore.dev>
In-Reply-To: <30064.rc142479706@nixpkgs.nixlore.dev>
References: <30064@nixpkgs.nixlore.dev> <30064.rc142479706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30064#discussion_r142723887
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -22,6 +22,7 @@ in
>  
>      buildInputs = [ erlang rebar makeWrapper ];
>  
> +    LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";

@gleber sorry for the confusion, I was just suggesting to make it conditional with eg. `stdenv.lib.optionalString stdenv.isLinux` to avoid breaking the darwin build
