From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: Fix locale problem on NixOS
Date: Tue, 03 Oct 2017 18:22:54 +0000
Message-ID: <30064.rc142482335@nixpkgs.nixlore.dev>
In-Reply-To: <30064.rc142479706@nixpkgs.nixlore.dev>
References: <30064@nixpkgs.nixlore.dev> <30064.rc142479706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30064#discussion_r142482335
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -22,6 +22,7 @@ in
>  
>      buildInputs = [ erlang rebar makeWrapper ];
>  
> +    LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";

Any ideas on a solution which would work both on Linux and on Mac osx?
