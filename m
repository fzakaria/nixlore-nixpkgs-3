From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Tue, 08 Sep 2020 11:23:28 +0000
Message-ID: <86225.rc484842695@nixpkgs.nixlore.dev>
In-Reply-To: <86225.patch.ebd199184d72@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev> <86225.patch.ebd199184d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r484842695
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
> @@ -0,0 +1,161 @@
> [...]
> +    localnet ${cfg.localnet}
> +    [ProxyList]
> +    ${builtins.concatStringsSep "\n"
> +      (lib.mapAttrsToList (k: v: "${v.type} ${v.host} ${builtins.toString v.port}") cfg.proxies)}
> +  '';
> +
> +  proxyOptions = {
> +    options = {

Another suggestion: Add an `enable` for each proxy such that they can easily be turned off without having to override the proxy attribute set.
