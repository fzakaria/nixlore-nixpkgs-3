From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Mon, 09 Nov 2026 16:23:44 +0000
Message-ID: <579553.rc4515106454@nixpkgs.nixlore.dev>
In-Reply-To: <579553.patch.bd1b606d0801@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev> <579553.patch.bd1b606d0801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553#discussion_r4515106454
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109162344.21uJJ70f2h71RjM89lxMLMnT6UpDhLJfpD8_A68fFf0@z>

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -99,6 +99,23 @@ in
> [...]
> +      # ntfy needs CAP_NET_BIND_SERVICE only to listen on a port below 1024.
> +      # Keep it for an address whose port doesn't parse.
> +      listenAddresses = lib.filter (address: address != null && address != "") (
> +        map (name: cfg.settings.${name} or null) [
> +          "listen-http"
> +          "listen-https"
> +          "smtp-server-listen"
> +        ]

```suggestion
        map (name: cfg.settings.${name} or null) (
          [
            "listen-http"
            "listen-https"
          ]
          ++ lib.optional (
            (cfg.settings.smtp-server-domain or null) != null
            || (cfg.settings.smtp-server-listen or null) != null
          ) [ "smtp-server-listen" ]
        )
```

Something in this lines could make it ignore unconfigured smtp settings.

My diff was not tested.
