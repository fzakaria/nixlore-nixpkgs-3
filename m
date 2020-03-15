From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: remove withoutClient
Date: Sun, 15 Mar 2020 13:08:04 +0000
Message-ID: <82649.rc392672190@nixpkgs.nixlore.dev>
In-Reply-To: <82649.rc392671731@nixpkgs.nixlore.dev>
References: <82649@nixpkgs.nixlore.dev> <82649.rc392671731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82649#discussion_r392672190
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

Yes it does - the whole thing is wrapped inside a `optionalString withoutClient` - so everything inside needs to go.
