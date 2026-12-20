From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: allow specifying multiple entrypoints in custom-lovelace-modules; home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints
Date: Sun, 20 Dec 2026 23:06:19 +0000
Message-ID: <604952.rc4995490291@nixpkgs.nixlore.dev>
In-Reply-To: <604952.rc4995369310@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev> <604952.rc4995369310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952#discussion_r4995490291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220230619.axXh3jruh0fnTJEODXU6yRyodbAn0HKmHsSYp3I_INQ@z>

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/README.md b/pkgs/servers/home-assistant/custom-lovelace-modules/README.md
> @@ -2,12 +2,23 @@
> [...]
> +```nix
> +{
> +  passthru.entrypoints = [
> +    "demo-card.js"
> +    "demo-editor-card.js"
> +  ];
> +}
> +```

We do not have a dedicated entrypoint, so that lib.warnIf was the best thing I could come up with:

```
evaluation warning: light-entity-card uses legacy passthru.entrypoint, rename it to passthru.entrypoints
evaluation warning: navbar-card uses legacy passthru.entrypoint, rename it to passthru.entrypoints
evaluation warning: sonos-card uses legacy passthru.entrypoint, rename it to passthru.entrypoints
```
