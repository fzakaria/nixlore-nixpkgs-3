From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 16:11:01 +0000
Message-ID: <72889.rc343185422@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343185422
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          This option enables a systemd socket unit that listens on the
> +          well-known address used by lorri, a nix-shell replacement for project
> +          development. When a lorri client connects to the socket, systemd
> +          starts the lorri daemon as a service.

```
Enables the daemon for `lorri`, a nix-shell replacement for project development.
Socket-activated, daemon starts on first request by the `lorri` command.
```

Huh, cool, when we enable timeouts for the daemon, we could kill it when all projects time out and the socket activation would take care of restarting it.
