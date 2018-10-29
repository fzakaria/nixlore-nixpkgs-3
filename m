From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 13:36:44 +0000
Message-ID: <49228.rc228926593@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766700@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228926593
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +            css = builtins.replaceStrings ["\n"] [""] '''
> +              body {
> +                font: 15pt Arial;
> +              }
> +            ''';
> +          }
> +        '';
> +        default = default-config;

I can confirm that the program uses its defaults internally without issues, thanks! Didn't think of this.

BTW, the merging-with-default behavior was handled before with `DEFAULT = default-config // cfg.configuration // { to = cfg.to; };`, which took `default-config`.

I'm still fixing the type as you advised so that the user can define parts of the option at different places. :)

I'm taking `default-config` and making it into a `literalExample`, so that the user has an idea of what they can use :)
