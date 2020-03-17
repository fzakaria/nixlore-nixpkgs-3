From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 18:58:30 +0000
Message-ID: <82794.rc393903233@nixpkgs.nixlore.dev>
In-Reply-To: <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393903233
X-GitHub-Login: Ma27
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

Should we add a few more usage instructions in the nixpkgs docs? (e.g. `doc/builders/packages` or `doc/language-frameworks`?)
