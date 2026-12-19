From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bootvine: add kmscon.enable; bootvine: 0.2.0 -> 0.5.0
Date: Sat, 19 Dec 2026 16:40:18 +0000
Message-ID: <600978.rc4988832341@nixpkgs.nixlore.dev>
In-Reply-To: <600978.rc4987614794@nixpkgs.nixlore.dev>
References: <600978@nixpkgs.nixlore.dev> <600978.rc4987614794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600978#discussion_r4988832341
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
> @@ -80,53 +155,93 @@ in
> [...]
> -        unitConfig.DefaultDependencies = false;
> -        serviceConfig = consoleServiceConfig // {
> -          ExecStart = "${bootvineExe} --shutdown ${configArgs}";
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      {
> +        environment = {
> +          systemPackages = [ cfg.package ];

Dropped. The units use store paths, so nothing needs it on the PATH. For the CLI, the settings description now points to `nix run nixpkgs#bootvine -- defaults --format nix`.
