From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 18:59:14 +0000
Message-ID: <82794.rc393903649@nixpkgs.nixlore.dev>
In-Reply-To: <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393903649
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -1,196 +1,111 @@
> [...]
> -  , pcntlSupport ? config.php.pcntl or true
> -  , pdo_odbcSupport ? config.php.pdo_odbc or true
> -  , postgresqlSupport ? config.php.postgresql or true
> -  , pdo_pgsqlSupport ? config.php.pdo_pgsql or true
> -  , readlineSupport ? config.php.readline or true
> -  , sqliteSupport ? config.php.sqlite or true
> -  , soapSupport ? (config.php.soap or true) && (libxml2Support)
> -  , zlibSupport ? config.php.zlib or true

IMHO the removal of those nixpkgs-config values should be noted e.g. in the release-notes as well.
