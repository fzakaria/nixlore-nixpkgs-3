From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: resolve GHSA-mfpr-ww27-42p4
Date: Wed, 16 Dec 2026 21:53:53 +0000
Message-ID: <602096.rc4953810485@nixpkgs.nixlore.dev>
In-Reply-To: <602096.patch.6cdb672e470c@nixpkgs.nixlore.dev>
References: <602096@nixpkgs.nixlore.dev> <602096.patch.6cdb672e470c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602096#discussion_r4953810485
X-GitHub-Login: smaeul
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

These upstream names don't match what the module uses above (`frigate-(mqtt-ws|jsmpeg|go2rtc)`), so this never matches and causes:
```
frigate[3107869]: Traceback (most recent call last):
frigate[3107869]:   File "/nix/store/z8midf62v7d8qkh01gfsr0bvvvx1yfjf-python3-3.13.18/lib/python3.13/wsgiref/handlers.py", line 137, in run
frigate[3107869]:     self.result = application(self.environ, self.start_response)
frigate[3107869]:                   ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
frigate[3107869]:   File "/nix/store/gjf8h1hwl2sljqn32vfc8vlzgamj58fq-python3.13-ws4py-0.6.0/lib/python3.13/site-packages/ws4py/server/wsgiutils.py", line 101, in __call__
frigate[3107869]:     raise HandshakeError('Header %s is not defined' % key)
frigate[3107869]: ws4py.exc.HandshakeError: Header HTTP_CONNECTION is not defined
```
