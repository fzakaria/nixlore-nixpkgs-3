From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: accept conf override as attrset and str
Date: Sun, 01 Mar 2020 21:05:56 +0000
Message-ID: <81452.rc386140782@nixpkgs.nixlore.dev>
In-Reply-To: <81452.patch.7d2e1a9b1937@nixpkgs.nixlore.dev>
References: <81452@nixpkgs.nixlore.dev> <81452.patch.7d2e1a9b1937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81452#discussion_r386140782
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
> @@ -4,11 +4,13 @@
> [...]
> +  privacyOverrides = writeText "riot-config-privacy.json" (builtins.toJSON {
>      disable_guests = true; # disable automatic guest account registration at matrix.org
>      piwik = false; # disable analytics
> -  };
> -  configOverrides = writeText "riot-config-overrides.json" (builtins.toJSON (noPhoningHome // conf));
> +  });
> +  userOverrides = writeText "riot-config-user.json" (
> +    with builtins; if isAttrs conf then toJSON conf else conf

I'm not a fan of options that have no proper type.
I think it would be better to add a `configFile` option for this: it would still be a breaking change but it would only happen in the next relase, with a mention in the release notes.
