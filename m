From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Sat, 08 Jul 2017 20:59:29 +0000
Message-ID: <25274.rc126290034@nixpkgs.nixlore.dev>
In-Reply-To: <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r126290034
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,81 +1,129 @@
> [...]
> +      NIX_CFLAGS_COMPILE = "-I${python}/include/${python.libPrefix}"
> +        # Fix '_res_9_init: undefined symbol' error
> +        + (stdenv.lib.optionalString stdenv.isDarwin "-DBIND_8_COMPAT=1 -lresolv");
> +
> +      postInstall = with stdenv.lib; ''
> +        for p in ${concatMapStringsSep " " (p: p.name) enabledPlugins}; do
> +          from=$out/lib/weechat/plugins/$p.so
> +          to=''${!p}/lib/weechat/plugins/$p.so

These single quotes look out of place, but perhaps this is intentional.
