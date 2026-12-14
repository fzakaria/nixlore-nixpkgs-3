From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Mon, 14 Dec 2026 12:22:57 +0000
Message-ID: <602260.rc4912894756@nixpkgs.nixlore.dev>
In-Reply-To: <602260.patch.2691731dae94@nixpkgs.nixlore.dev>
References: <602260@nixpkgs.nixlore.dev> <602260.patch.2691731dae94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260#discussion_r4912894756
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214122257.oidtI0EWBu0LT1IN6l0iwK51rLEmaLiaOUXXpMTiNPI@z>

> diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
> @@ -69,6 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "MUSE_MODULE_DIAGNOSTICS_CRASHPAD_CLIENT" false)
>      # Don't build unit tests unless we are going to run them.
>      (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
> +    # Also enables QT_ADD_WEBSOCKET in SetupConfigure.cmake. Upstream's release
> +    # CI sets this for their binaries, and MuseScore only builds the plugin
> +    # WebSocket API (`MuseApi.Websocket`) with it; plugins that talk to external
> +    # tools over WebSocket need that API.

This comment is good, and it makes the AI written commit message and PR exhaustive descriptions redundent. Please remove these.
