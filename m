From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Sun, 09 Jul 2017 08:03:41 +0000
Message-ID: <25274.rc126298615@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc126290052@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc126290052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r126298615
X-GitHub-Login: lheckemann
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

3 reasons not to change this which would be each be enough standing alone IMO:

 - It supports other protocols such as XMPP through plugins/scripts.
 - The IRC plugin can be removed/excluded.
 - **This description is copied from [the website](https://weechat.org/).**

Consider looking stuff up if you're not even sure it's wrong rather than trying to correct me?
