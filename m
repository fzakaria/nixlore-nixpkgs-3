From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Thu, 16 Jan 2020 23:47:11 +0000
Message-ID: <77444.rc367707189@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.496dff35cb5b@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.496dff35cb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r367707189
X-GitHub-Login: infinisil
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

You can assign these defaults in the `config` section of the module with
```nix
{
  config.services.mailman.webSettings = {
    DEFAULT_FROM_EMAIL = mkDefault cfg.siteOwner;
    SERVER_EMAIL = mkDefault cfg.siteOwner;
    # ...
  };
}
```

Then you don't need to do this overriding here and makes the defaults inspectable.
