From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unmark broken package: dhall-lsp-server
Date: Fri, 22 May 2020 00:38:53 +0000
Message-ID: <88426.rc428985952@nixpkgs.nixlore.dev>
In-Reply-To: <88426@nixpkgs.nixlore.dev>
References: <88426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88426#discussion_r428985952
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -71436,7 +71436,7 @@ self: {
>         description = "Language Server Protocol (LSP) server for Dhall";
>         license = stdenv.lib.licenses.mit;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;
> +       broken = false;

```suggestion
       broken = true;
```

Generally when sending PRs for Haskell stuff, we don't directly edit the `hackage-packages.nix` file, but instead wait for the daily updater service to regenerate it.
