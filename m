From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 20:05:40 +0000
Message-ID: <82794.rc393938058@nixpkgs.nixlore.dev>
In-Reply-To: <82794.rc393903233@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.rc393903233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393938058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -1,196 +1,111 @@
> [...]
> -  , sodiumSupport ? (config.php.sodium or true) && (lib.versionAtLeast version "7.2")
> -  , tidySupport ? (config.php.tidy or false)
> -  , argon2Support ? (config.php.argon2 or true) && (lib.versionAtLeast version "7.2")
> -  , libzipSupport ? (config.php.libzip or true) && (lib.versionAtLeast version "7.2")
> -  , phpdbgSupport ? config.php.phpdbg or true
> +
> +  # Build a minimal php
> +  , minimalBuild ? config.php.minimal or false

Nixpkgs docs are supposed to be for building packages (package build support). I guess section for PHP build support like `composer2nix` might make sense but user docs is better suited for NixOS docs.
