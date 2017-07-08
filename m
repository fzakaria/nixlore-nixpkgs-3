From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Sat, 08 Jul 2017 21:00:30 +0000
Message-ID: <25274.rc126290052@nixpkgs.nixlore.dev>
In-Reply-To: <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r126290052
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,81 +1,129 @@
> [...]
> +      '';
>  
> -  NIX_CFLAGS_COMPILE = "-I${python}/include/${python.libPrefix}"
> -    # Fix '_res_9_init: undefined symbol' error
> -    + (stdenv.lib.optionalString stdenv.isDarwin "-DBIND_8_COMPAT=1 -lresolv");
> +      meta = {
> +        homepage = http://www.weechat.org/;
> +        description = "A fast, light and extensible chat client";

I think it's an IRC client, because that's builtin.
