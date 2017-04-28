From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Fri, 28 Apr 2017 11:30:18 +0000
Message-ID: <25274.rc113906639@nixpkgs.nixlore.dev>
In-Reply-To: <25274.rc113822008@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.rc113822008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r113906639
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

Right, that makes sense... so something like d421f4aefcaddf0ec07582ffb62fa6f625dd8f96 ?

(usage: `weechat.override {withPlugins = ["perl" "python" "ruby"];}`)
