From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Mon, 24 Aug 2020 13:53:26 +0000
Message-ID: <49413.rc475625089@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc475247583@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc475247583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475625089
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,335 @@
> [...]
> +          <option>basicAuth.user</option>.
> +        '';
> +      };
> +    };
> +
> +    mirakurunPath =  mkOption (let
> +      # Should be kept in sync with services.mirakurun.serverSettings.path
> +      sockPath = "/var/run/mirakurun/mirakurun.sock";

Fixed. Since `config.services.mirakurun.serverSettings` is a YAML type, the `path` setting wasn't exposed. So I created an alias option `config.services.unixSocket`. I suppose it shouldn't be possible to create conflicting settings though, because I haven't used `mkDefault` for `serverSettings.path`. I didn't use freeform modules for this option because `config.services.mirkaurun.serverSettings.path` is a bit too obscure, especially when referenced from other modules.
