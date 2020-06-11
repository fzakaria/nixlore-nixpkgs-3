From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Thu, 11 Jun 2020 11:09:42 +0000
Message-ID: <88940.rc438709473@nixpkgs.nixlore.dev>
In-Reply-To: <88940.patch.042a2d8bafe4@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.patch.042a2d8bafe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r438709473
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,80 @@
> [...]
> +      serviceConfig = {
> +        User = "convos";
> +        Group = "convos";
> +        Environment = [
> +          "CONVOS_HOME=%S/convos"
> +          "CONVOS_REVERSE_PROXY=${if cfg.reverseProxy then "1" else "0"}"
> +          "MOJO_LISTEN=http://${toString cfg.listenAddress}:${toString cfg.listenPort}"
> +        ];

You could move this chunk of configuration from `serviceConfig` into `systemd.services.convos` and write it the following way instead:

```suggestion
        environment = {
          CONVOS_HOME = "%S/convos";
          CONVOS_REVERSE_PROXY = if cfg.reverseProxy then "1" else "0"; # I'm guessing simply putting cfg.reverseProxy; would even work here...
          MOJO_LISTEN = "http://${toString cfg.listenAddress}:${toString cfg.listenPort}";
        };
```
