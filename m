From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857425@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857425
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.xQiUS9ZuCjhMThOd6MnCqQqhJHKyfWMou6zES-xiz6c@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +                default = null;
> +                description = "Path of cert file.";
> +              };
> +              key_file = lib.mkOption {
> +                type = lib.types.nullOr lib.types.path;
> +                default = null;
> +                description = "Path of key file.";
> +              };

Use `lib.types.externalPath` for `key_file` so a nix path literal can't accidentally copy a tls priv key into `/nix/store`:

```suggestion
              key_file = lib.mkOption {
                type = lib.types.nullOr lib.types.externalPath;
                default = null;
                example = "/var/lib/acme/example.org/key.pem";
                description = "Path to the TLS private key file, loaded into the service via systemd `LoadCredential`.";
              };
```
