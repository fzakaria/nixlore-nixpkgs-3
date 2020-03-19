From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Thu, 19 Mar 2020 12:39:33 +0000
Message-ID: <82929.rc394995065@nixpkgs.nixlore.dev>
In-Reply-To: <82929.patch.d37a0dca1322@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.patch.d37a0dca1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r394995065
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -0,0 +1,209 @@
> [...]
> +
> +    services.gerrit.config = {
> +      cache.directory = "/var/cache/gerrit";
> +      container.heapLimit = cfg.heapLimit;
> +      gerrit.basePath = lib.mkDefault "git";
> +      gerrit.serverId = cfg.serverId;
> +      httpd.inheritChannel = "true";
> +      httpd.listenUrl = lib.mkDefault "proxy-http://${cfg.listenAddress}";

I'm not sure we should set `proxy-http` as default. `proxy-https` is equally if not more likely in reasonably-configured production. If someone naively exposes `proxy-http` as-is, anyone can spoof client IPs. I suspect the regular `http` mode is the only sane default absent easy-to-disable ACME integration.
