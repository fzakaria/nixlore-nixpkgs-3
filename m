From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Fri, 07 Aug 2020 17:21:51 +0000
Message-ID: <48740.rc467170689@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467170689
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +        group = "video";
> +        isSystemUser = true;
> +      };
> +
> +      services.mirakurun.serverSettings = {
> +        inherit (cfg) logLevel;
> +        path = mkIf (cfg.domainSocket != null) cfg.domainSocket;
> +        port = mkIf (cfg.port != null) cfg.port;

These values should be set with `mkDefault` when the user is free to change them. If `logLevel` and `domainSocket` are unnecessary extra options, this could look like
```suggestion
        logLevel = mkDefault 2;
        path = mkDefault "/var/run/mirakurun/mirakurun.sock";
        port = mkIf (cfg.port != null) (mkDefault cfg.port);
```
