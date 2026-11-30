From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857440@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857440
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.ot3cBK68I65RqZ_RqOTpzKUlfyKPP-gpMqHh7vaMdvs@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +      + lib.optionalString (certFile != null) ''
> +        export OPENLIST_CERT_FILE="''${CREDENTIALS_DIRECTORY}/tls-cert"
> +        export CERT_FILE="''${CREDENTIALS_DIRECTORY}/tls-cert"
> +      ''
> +      + lib.optionalString (keyFile != null) ''
> +        export OPENLIST_KEY_FILE="''${CREDENTIALS_DIRECTORY}/tls-key"
> +        export KEY_FILE="''${CREDENTIALS_DIRECTORY}/tls-key"
> +      '';

`export` in `preStart` (`ExecStartPre`) runs in a separate process from `ExecStart`, so these env vars never reach the OpenList server.

Instead, remove these `export` lines and rewrite `.scheme.cert_file` / `.scheme.key_file` in `/run/openlist/new` via `jq` right before merging into `config.json` (which also works with `force = true`):

```nix
        + lib.optionalString (certFile != null || keyFile != null) ''
          jq \
${lib.optionalString (certFile != null) ''--arg cert "$CREDENTIALS_DIRECTORY/tls-cert"''} \
            ${lib.optionalString (keyFile != null) ''--arg key "$CREDENTIALS_DIRECTORY/tls-key"''} \
            '${
              lib.concatStringsSep " | " (
                lib.optional (certFile != null) ".scheme.cert_file = $cert"
                ++ lib.optional (keyFile != null) ".scheme.key_file = $key"
              )
            }' /run/openlist/new > /run/openlist/new.tls
          mv /run/openlist/new.tls /run/openlist/new
        ''
```
