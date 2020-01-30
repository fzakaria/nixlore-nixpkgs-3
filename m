From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Thu, 30 Jan 2020 16:57:18 +0000
Message-ID: <77444.rc373071493@nixpkgs.nixlore.dev>
In-Reply-To: <77444.rc367707189@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.rc367707189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r373071493
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -6,37 +6,18 @@ let
> [...]
> +  settings = {
> +    DEFAULT_FROM_EMAIL = cfg.siteOwner;
> +    SERVER_EMAIL = cfg.siteOwner;
> +    ALLOWED_HOSTS = [ "localhost" "127.0.0.1" ] ++ cfg.webHosts;
> +    COMPRESS_OFFLINE = true;
> +    STATIC_ROOT = "/var/lib/mailman-web/static";
> +    MEDIA_ROOT = "/var/lib/mailman-web/media";
> +  } // cfg.webSettings;

Not possible until #75584, and I don’t think this should have to wait until then.
