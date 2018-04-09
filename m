From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 06:12:43 +0000
Message-ID: <38586.rc179994883@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179994883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,202 @@
> [...]
> +  cfg = config.services.stubby;
> +
> +  stateDir = "/var/lib/stubby";
> +  fallbacks = concatMapStringsSep "\n  " (x: "- ${x}") cfg.fallbackProtocols;
> +  listeners = concatMapStringsSep "\n  " (x: "- ${x}") cfg.listenAddresses;
> +
> +  # split string at @ to get the listening port.
> +  getPort = x: toInt (builtins.elemAt (splitString "@" x) 1);

When I only specify:

```nix
{}: {
services.stubby.enable = true;
}
```

I get:

```
error: list index 1 is out of bounds, at /home/joerg/git/nixpkgs/nixos/modules/services/networking/stubby.nix:13:23
(use '--show-trace' to show detailed location information)
make: *** [Makefile:7: test] Error 1
make: Leaving directory '/home/joerg/git/nixos-shell'
```
