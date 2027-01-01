From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightscout: init at 15.0.9, nixos/nightscout: init
Date: Fri, 01 Jan 2027 00:28:02 +0000
Message-ID: <609765.rc5113760364@nixpkgs.nixlore.dev>
In-Reply-To: <609765.rc5108826713@nixpkgs.nixlore.dev>
References: <609765@nixpkgs.nixlore.dev> <609765.rc5108826713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609765#discussion_r5113760364
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nightscout.nix b/nixos/modules/services/web-apps/nightscout.nix
> @@ -0,0 +1,136 @@
> [...]
> +      default = null;
> +      description = ''
> +        Path to an environment file containing sensitive configuration such as `API_SECRET` and `MONGODB_URI`.
> +
> +        Values in this file override those specified in {option}`${opt.settings}`.
> +      '';
> +      example = "/run/secrets/nightscout.env";
> +    };

Ideally, if I read the RFC correctly, the RFC tells to avoid non-attrset settings. Not sure if thats doable in this case. I'd wait for someone else more familiar with the schemes to comment/review.

Btw had a quick look at sops. Judging by the README `config.sops.secrets."some-secret".path` seems to be actually a string type and not a path type.
