From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow autostart when listening for unix socket
Date: Sun, 28 Mar 2021 21:03:04 +0000
Message-ID: <82005.rc602932134@nixpkgs.nixlore.dev>
In-Reply-To: <82005.patch.7a2e940a3f92@nixpkgs.nixlore.dev>
References: <82005@nixpkgs.nixlore.dev> <82005.patch.7a2e940a3f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82005#discussion_r602932134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -148,7 +148,9 @@ in {
>        description = "Music Player Daemon Socket";
>        wantedBy = [ "sockets.target" ];
>        listenStreams = [
> -        "${optionalString (cfg.network.listenAddress != "any") "${cfg.network.listenAddress}:"}${toString cfg.network.port}"
> +        (if pkgs.lib.hasPrefix "/" cfg.network.listenAddress

```suggestion
        (if hasPrefix "/" cfg.network.listenAddress
```
