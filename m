From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Sun, 17 May 2020 11:55:56 +0000
Message-ID: <84952.rc426252628@nixpkgs.nixlore.dev>
In-Reply-To: <84952.patch.e958afa0a9a1@nixpkgs.nixlore.dev>
References: <84952@nixpkgs.nixlore.dev> <84952.patch.e958afa0a9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952#discussion_r426252628
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -289,11 +285,9 @@ in {
>        phpfpm = lib.mkIf useNginx {
>          pools.zoneminder = {
>            inherit user group;
> +          phpPackage = pkgs.php.withExtensions (e: pkgs.php.enabledExtensions ++ [ e.apcu ]);

I'm pretty sure that this will fail on current master, we did another change in #85026 :wink: 
```suggestion
          phpPackage = pkgs.php.withExtensions ({ enabled, all }: enabled ++ [ all.apcu ]);
```

This should work with the updated `withExtensions`, so a rebase on master and this fix and it should be all fine :slightly_smiling_face:
