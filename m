From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 15:53:42 +0000
Message-ID: <45728.rc213735665@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc213716467@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc213716467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r213735665
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,103 @@
> [...]
> +            description = "Package which contains the actual script.";
> +          };
> +        };
> +      });
> +      default = [];
> +      example = literalExample ''
> +        [
> +          { name = "share/jabber.py"; script = pkgs.weechat-xmpp }

you're absolutely right! I originally wanted to define a pre-defined output structure for derivations which feature weechat scripts, but dropped the idea later and kept the (admittedly too complex submodule type).
