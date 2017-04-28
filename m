From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 28 Apr 2017 06:22:30 +0000
Message-ID: <25274.rc113859206@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc113822008@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc113822008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r113859206
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -18,64 +19,92 @@ assert tclSupport -> tcl != null;
> [...]
> +        homepage = http://www.weechat.org/;
> +        description = "A fast, light and extensible chat client";
> +        license = stdenv.lib.licenses.gpl3;
> +        maintainers = with stdenv.lib.maintainers; [ lovek323 garbas the-kenny ];
> +        platforms = stdenv.lib.platforms.unix;
> +      };
> +    };
> +in weechat // {

I'm aware of this; the idea behind the approach I've used here is to take advantage of weechat's modularity to significantly reduce weechat's closure size without the need for rebuilding weechat itself (as is necessary if any of the `xSupport` flags are passed in). Customising weechat's plugins has already been possible simply by disabling them in the build, but that means that it needs to be rebuilt on the user's end which somewhat dampens the resulting improvement in closure size as all the build deps need to be available (at least initially) and the build takes longer.
