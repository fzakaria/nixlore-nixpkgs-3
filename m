From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steem: init at 0.20.6
Date: Thu, 29 Nov 2018 22:06:45 +0000
Message-ID: <51197.rc237677409@nixpkgs.nixlore.dev>
In-Reply-To: <51197.rc237542024@nixpkgs.nixlore.dev>
References: <51197@nixpkgs.nixlore.dev> <51197.rc237542024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51197#discussion_r237677409
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/steem/default.nix b/pkgs/applications/altcoins/steem/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    # These are for some sublib and can safely(?) be turned off
> +    #"-DSNAPPY_ROOT_DIR=${snappy}" # Defining them like this doesn't work, for some reason
> +    "-DWITH_SNAPPY=OFF"
> +    "-DWITH_ZLIB=OFF"
> +    "-DWITH_BZ2=OFF"
> +  ];
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=misleading-indentation" ];

Some sublib wants snappy, zlib, bzip2, but compiles and seems to work fine with them off. They're off because I couldn't get the configure flag directing it to the libpaths in the nix store to work.

That particular warning is treated as an error.
