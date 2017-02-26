From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 26 Feb 2017 13:11:59 +0000
Message-ID: <18842.rc103104341@nixpkgs.nixlore.dev>
In-Reply-To: <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r103104341
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,173 @@
> [...]
> +        '';
> +    };
> +    networking.nftables.ruleset = mkOption {
> +      type = types.lines;
> +      default =
> +        ''
> +          table inet filter {
> +            # Block all IPv4/IPv6 input traffic except SSH.

```
ct state {established, related} accept
iifname lo accept
```
> Block all IPv4/IPv6 input traffic except SSH.

Doesn't block all traffic... (only new traffic)
I don't like that port 22 is hard-coded.
