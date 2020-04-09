From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 09 Apr 2020 15:35:10 +0000
Message-ID: <84783.rc406293063@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r406293063
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      mkIf cfg.enable {
> +        systemd.services.k3s = let
> +          flags = concatStrings (
> +            intersperse " " (
> +              remove "" [
> +                (if cfg.docker then "--docker" else "")
> +                (if (cfg.serverAddr != "") then "--server ${cfg.serverAddr}" else "")
> +                (if (cfg.token != "") then "--token ${cfg.token}" else "")

Here could be something like this:
```
optional (cfg.role == "agent") "--server ${cfg.serverAddr} --token ${cfg.token}"
```
So setting `serverAddr` and `token` to empty string will not be required. Default value for `serverAddr` could also be dropped.
