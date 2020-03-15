From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: remove withoutClient
Date: Sun, 15 Mar 2020 14:15:27 +0000
Message-ID: <82649.rc392677834@nixpkgs.nixlore.dev>
In-Reply-To: <82649.rc392671731@nixpkgs.nixlore.dev>
References: <82649@nixpkgs.nixlore.dev> <82649.rc392671731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82649#discussion_r392677834
X-GitHub-Login: Izorkin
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

> Your proposed patch would now still remove `$out"/lib/mysql/plugin/auth_gssapi_client.so` on non-darwin, even though we didn't do that before (as it was guarded inside the `optionalString withoutClient`)

https://github.com/NixOS/nixpkgs/commit/b8a6649797a73f75586c589a1b4c8197d9920c43#diff-6967ff0d62d213fc6cd7c7d8207e3f11R171-R177
