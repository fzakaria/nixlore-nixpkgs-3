From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: allow specifying multiple entrypoints in custom-lovelace-modules; home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints
Date: Sun, 20 Dec 2026 22:37:02 +0000
Message-ID: <604952.rc4995369310@nixpkgs.nixlore.dev>
In-Reply-To: <604952.patch.ecb81e98fbc2@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev> <604952.patch.ecb81e98fbc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952#discussion_r4995369310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220223702.1TYkMhIpOupM-QiX2rsW0KNXykNO4kw5GM44R9R4iPU@z>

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

I nearly missed the singular vs plural difference. I think we should just have one canonical name for this purpose. That one is `entrypoint` right now. It can become `entrypoints` if we migrate all consumers and ideally raise a warning in the builder with `passthru.entrypoint` is set.
