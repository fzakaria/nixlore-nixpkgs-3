From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Sat, 21 Sep 2019 10:43:41 +0000
Message-ID: <68604.rc326855819@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc326786073@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc326786073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326855819
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +        default = null;
> +        description = "Group id to run with.";
> +      };
> +
> +      signal = mkOption {
> +        type = types.nullOr types.int;
> +        default = null;
> +        description = "Signal to send to the command when exit it (default: 1, SIGHUP).";

I guess it's the signal ttyd sends to the process when you close the websocket connection.
Made the value 1.

https://github.com/tsl0922/ttyd#command-line-options
