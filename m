From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk: 6.3.2 -> 6.5.1
Date: Sat, 01 Dec 2018 00:14:56 +0000
Message-ID: <51225.rc238038870@nixpkgs.nixlore.dev>
In-Reply-To: <51225.patch.fbf0efc6a72a@nixpkgs.nixlore.dev>
References: <51225@nixpkgs.nixlore.dev> <51225.patch.fbf0efc6a72a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51225#discussion_r238038870
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/default.nix b/pkgs/servers/search/elasticsearch/default.nix
> @@ -19,14 +19,15 @@ stdenv.mkDerivation (rec {
> [...]
> +      else "0j3q02c4rw8272w07hm64sk5ssmj4gj8s3qigsbrq5pgf8b03fvs";
>    };
>  
>    patches = [ ./es-home-6.x.patch ];
>  
>    postPatch = ''
>      sed -i "s|ES_CLASSPATH=\"\$ES_HOME/lib/\*\"|ES_CLASSPATH=\"$out/lib/*\"|" ./bin/elasticsearch-env
> +    sed -i "s|ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/\*\"|ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/\*\"|" ./bin/elasticsearch-cli

How about using `substituteInPlace` for both? I don't spot regexes here and it should be more readable.
