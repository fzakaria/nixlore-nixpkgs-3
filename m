From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: remove withoutClient
Date: Sun, 15 Mar 2020 14:00:53 +0000
Message-ID: <82649.rc392676597@nixpkgs.nixlore.dev>
In-Reply-To: <82649.rc392671731@nixpkgs.nixlore.dev>
References: <82649@nixpkgs.nixlore.dev> <82649.rc392671731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82649#discussion_r392676597
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -185,14 +180,6 @@ server = stdenv.mkDerivation (common // {
> [...]
>      rm "$out"/bin/{mysql_client_test,mysqltest}
>      rm -r "$out"/data # Don't need testing data
> -  '' + optionalString withoutClient ''
> -    ${ # We don't build with GSSAPI on Darwin
> -      optionalString (!stdenv.hostPlatform.isDarwin) ''
> -        rm "$out"/lib/mysql/plugin/auth_gssapi_client.so
> -      ''
> -    }

`withoutClient` defaults to false, meaning, everything from https://github.com/NixOS/nixpkgs/pull/82649/files#diff-6967ff0d62d213fc6cd7c7d8207e3f11L188 till https://github.com/NixOS/nixpkgs/pull/82649/files#diff-6967ff0d62d213fc6cd7c7d8207e3f11L195 is always false and can be removed.

Your proposed patch would now still remove `$out"/lib/mysql/plugin/auth_gssapi_client.so` on non-darwin, even though we didn't do that before (as it was guarded inside  the `optionalString withoutClient`)
