From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Thu, 02 Jan 2020 23:13:28 +0000
Message-ID: <76349.rc362664530@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc361068918@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc361068918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r362664530
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -477,13 +516,47 @@ stdenv.mkDerivation ({
> [...]
> +
> +        ghcCommandCaps = stdenv.lib.toUpper ghcCommand';
> +
> +        mkDrvArgs = builtins.removeAttrs args [ "withHoogle" ];
> +      in stdenv.mkDerivation (mkDrvArgs // {
> +        name = mkDrvArgs.name or name;
> +
> +        depsBuildBuild = stdenv.lib.optional isCross ghcEnvForBuild;

Comment has been added
