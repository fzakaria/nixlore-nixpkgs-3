From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm: revert #63156
Date: Sun, 30 Jun 2019 11:14:34 +0000
Message-ID: <63931.rc298828925@nixpkgs.nixlore.dev>
In-Reply-To: <63931.patch.278d867a9b50@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev> <63931.patch.278d867a9b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931#discussion_r298828925
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/pool-options.nix b/nixos/modules/services/web-servers/phpfpm/pool-options.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fpmCfg = config.services.phpfpm;
> +in
> +
> +with lib; {
> +
> +  options = {
> +
> +    listen = mkOption {

```suggestion
    listen = mkOption {
      type = types.str;
      example = "/path/to/unix/socket";
      default = "/run/phpfpm/${poolName}.sock"; # TODO Get the pool name from somewhere
      defaultText = "/run/phpfpm/$poolName.sock";
      description = ''…'';
    };
```
