From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: resolve GHSA-mfpr-ww27-42p4
Date: Wed, 16 Dec 2026 23:13:46 +0000
Message-ID: <602096.rc4954677181@nixpkgs.nixlore.dev>
In-Reply-To: <602096.rc4953810485@nixpkgs.nixlore.dev>
References: <602096@nixpkgs.nixlore.dev> <602096.rc4953810485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602096#discussion_r4954677181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -717,13 +730,30 @@ in
> [...]
> +        # Only a WebSocket handshake to a backend that serves WebSockets is forwarded
> +        # as an upgrade. The API has no upgrade routes, and an HTTP server that is
> +        # sent an Upgrade header it does not act on may leave the request body
> +        # unread and parse it as the next request on the connection.
> +        map "$proxy_host:$http_upgrade" $frigate_forward_upgrade {
> +            volatile;
> +            default "";
> +            "~*^(mqtt_ws|jsmpeg|go2rtc):websocket$" "websocket";

Fix in https://github.com/NixOS/nixpkgs/pull/603446
